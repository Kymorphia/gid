//!kind utils Namespace
//!inhibit imports init funcs

public import std.typecons : Flag, No, Tuple, Yes;
public import std.traits : isCallable, Parameters, ParameterStorageClass, ParameterStorageClassTuple, ReturnType;

import core.memory : GC;
version (Posix) import core.sys.posix.pthread;
import core.stdc.string : strlen;
public import core.stdc.string : memset;
public import gid.core.wrap;
import std.conv : to;
import std.string : toStringz;
import std.traits : hasMember, isScalarType;
import gid.glib2.c.functions;
import gid.glib2.c.types;
import gid.glib2.types : SOURCE_REMOVE;
import gid.gobject2.boxed;
import gid.gobject2.object;
import gid.gobject2.c.functions;

// D runtime initialization and foreign thread attachment for C to D entry points (DiG, see gidAttachThread)
private __gshared bool gidRuntimeInitialized; // Set once the D runtime was initialized by gidInitRuntime()
private __gshared bool gidRuntimeInitFailed; // Set if Runtime.initialize() failed in gidInitRuntime() (not retried)

// Default GC factories. Declared at module scope so the names are not nested
// (a declaration inside gidInitRuntime would be mangled and fail to link).
private extern(C) void _d_register_conservative_gc();
private extern(C) void _d_register_precise_gc();
private extern(C) void _d_register_manual_gc();


version (Posix)
{
  private __gshared pthread_mutex_t gidRuntimeMutex = PTHREAD_MUTEX_INITIALIZER;
  private __gshared pthread_key_t gidDetachKey; // Thread key with a destructor detaching threads attached by gidAttachThread()
  private __gshared bool gidDetachKeyCreated;

  // Thread exit destructor of threads attached by gidAttachThread(): detach them from the D runtime, since a dead
  // attached thread makes the next GC stop-the-world hang
  private extern(C) void gidDetachThread(void* value) nothrow
  {
    import core.thread : thread_detachThis;
    thread_detachThis();
  }
}
else version (Windows)
{ // Slim reader/writer lock (kernel32, Vista+), not declared by druntime. Statically initialized (SRWLOCK_INIT is
  // all zeros), so it can be used before the D runtime is initialized.
  private struct GidSrwLock
  {
    void* ptr;
  }

  private extern(Windows) void AcquireSRWLockExclusive(GidSrwLock* lock) nothrow @nogc;
  private extern(Windows) void ReleaseSRWLockExclusive(GidSrwLock* lock) nothrow @nogc;

  private __gshared GidSrwLock gidRuntimeSrwLock; // SRWLOCK_INIT
}

// Lock of the D runtime initialization and thread detach key creation. Statically initialized, usable before the D
// runtime is initialized. Not recursive.
private void gidRuntimeLock() nothrow @nogc
{
  version (Posix)
    pthread_mutex_lock(&gidRuntimeMutex);
  else version (Windows)
    AcquireSRWLockExclusive(&gidRuntimeSrwLock);
}

// Unlock the lock locked by gidRuntimeLock()
private void gidRuntimeUnlock() nothrow @nogc
{
  version (Posix)
    pthread_mutex_unlock(&gidRuntimeMutex);
  else version (Windows)
    ReleaseSRWLockExclusive(&gidRuntimeSrwLock);
}

/**
 * Initialize the D runtime if this function didn't already (once, thread safe), for D shared libraries loaded by
 * non-D programs, such as libraries exporting GObject types (gid.gobject2.object.DigObjectExport calls it from a
 * library constructor and its exported get_type function). The runtime is not terminated: D objects may be referenced
 * from C until the process exits, and libraries registering static GTypes can't be unloaded. If a D program already
 * initialized (or will initialize) the runtime, this only increments its init count, so it is not terminated when
 * main() returns either.
 *
 * If the initialization fails (Runtime.initialize() returns false or throws), a critical error is logged and the
 * runtime is not considered initialized. It is not retried by later calls: a failed rt_init may have run part of the
 * initialization (sections, GC, some module constructors), so running it again could repeat side effects, and every
 * exported get_type call would log the error again.
 *
 * Before initialize(), the default GC factories are registered. This may run from a library constructor
 * (`_gidExportInit`) that, when Phobos is statically linked (dmd's default), executes before druntime's own
 * `pragma(crt_constructor)` GC registration; without the explicit register, dmd's gc_init then exits with
 * "No GC was initialized".
 */
void gidInitRuntime() nothrow
{
  import core.runtime : Runtime;
  import core.atomic : atomicLoad, atomicStore;

  if (atomicLoad(*cast(shared bool*)&gidRuntimeInitialized))
    return;

  gidRuntimeLock();
  scope(exit) gidRuntimeUnlock();

  if (gidRuntimeInitialized || gidRuntimeInitFailed)
    return;

  bool ok;

  try
  {
    // _gidExportInit is a crt_constructor and can run before druntime registers
    // the default GC factories (dmd with statically linked Phobos: those ctors
    // are later in .init_array). Runtime.initialize() then runs module
    // constructors that allocate, and dmd's gc_init exits with "No GC was
    // initialized". Register the factories first. Duplicate registration is
    // harmless (createGCInstance uses the first match).
    _d_register_conservative_gc();
    _d_register_precise_gc();
    _d_register_manual_gc();

    ok = Runtime.initialize();
  }
  catch (Throwable)
    ok = false;

  if (ok)
    atomicStore(*cast(shared bool*)&gidRuntimeInitialized, true);
  else
  {
    gidRuntimeInitFailed = true;

    // Plain C calls only, the runtime (and the GLib function pointers linked by module constructors) may not be
    // initialized
    enum msg = "D runtime initialization failed (gid.core.utils.gidInitRuntime)";

    if (g_log)
      g_log("Gid", GLogLevelFlags.LevelCritical, "%s", msg.ptr);
    else
    {
      import core.stdc.stdio : fprintf, stderr;
      fprintf(stderr, "Gid-CRITICAL: %s\n", msg.ptr);
    }
  }
}

/**
 * Attach the calling thread to the D runtime if it isn't attached. Called at C to D entry points which can be
 * reached from threads created by C (virtual method, signal and callback trampolines, GType class, interface and
 * instance initialization, toggle reference notification, exported get_type functions). Threads attached here are
 * detached when they exit (pthread key destructor), since a dead attached thread makes the next GC stop-the-world
 * hang. The check for an attached thread is a thread local variable read. The D runtime must be initialized (by the
 * D program or gidInitRuntime()).
 */
void gidAttachThread() nothrow
{
  import core.thread : Thread;

  if (Thread.getThis !is null) // Fast path: D thread or already attached
    return;

  gidAttachThreadSlow();
}

private void gidAttachThreadSlow() nothrow
{
  import core.thread : thread_attachThis;

  version (Posix)
  {
    import core.atomic : atomicLoad, atomicStore;

    bool keyCreated = atomicLoad(*cast(shared bool*)&gidDetachKeyCreated);

    if (!keyCreated)
    {
      gidRuntimeLock();

      keyCreated = gidDetachKeyCreated; // Only written under the lock
      if (!keyCreated && pthread_key_create(&gidDetachKey, &gidDetachThread) == 0)
      {
        keyCreated = true;
        atomicStore(*cast(shared bool*)&gidDetachKeyCreated, true);
      }

      gidRuntimeUnlock();
    }
  }

  try
    thread_attachThis();
  catch (Throwable)
    return;

  version (Posix) // Windows: druntime detaches threads of D DLLs on DLL_THREAD_DETACH
    if (keyCreated)
      pthread_setspecific(gidDetachKey, cast(void*)1); // Non-null value to have the destructor called on thread exit
}

/// Container ownership
enum GidOwnership
{
  None, /// No ownership transfer
  Container, /// Owns container
  Full, /// Owns container and the items in it
}

/// Get a C function pointer from either a gid C function variable or a real (extern(C)/static) D function
auto cFuncPtr(alias f)() nothrow @nogc
{
  static if (is(typeof(f) == function))
    return cast(void*)&f; // Real function: take its address
  else
    return cast(void*)f; // Function pointer variable: use its value
}

/**
 * Prevent the garbage collector from freeing or moving a memory region.
 * Necessary when passing data to C which might not have any remaining pointers to it in D heap memory.
 * Params:
 *   ptr = Pointer to anywhere inside the region to prevent collection/move of
 */
void ptrFreezeGC(const void* ptr) nothrow
{
  GC.addRoot(ptr);

  if (!GC.inFinalizer)
    GC.setAttr(ptr, GC.BlkAttr.NO_MOVE); // This call fails with an core.exception.InvalidMemoryOperationError if called during finalization
}

/**
 * Re-enable garbage collection and moving of a memory region which was frozen by ptrFreezeGC().
 * Params:
 *   ptr = Pointer to anywhere inside the region to re-enable garbage collection of
 */
void ptrThawGC(const void* ptr) nothrow
{
  GC.removeRoot(ptr);

  if (!GC.inFinalizer)
    GC.clrAttr(ptr, GC.BlkAttr.NO_MOVE); // This call fails with an core.exception.InvalidMemoryOperationError if called during finalization
}

/**
 * GDestroyNotify callback which can be used to re-enable garbage collection and moving for a memory region frozen by ptrFreezeGC().
 * Params:
 *   ptr = The data to re-enable garbage collection and moving of.
 */
extern(C) void ptrThawDestroyNotify(void* ptr) nothrow
{
  gidAttachThread();
  GC.removeRoot(ptr);
  GC.clrAttr(ptr, GC.BlkAttr.NO_MOVE);
}

/**
 * Duplicate a delegate in GC memory and freeze it so that it isn't garbage collected when still referenced from C code.
 * Params:
 *   dlg = Pointer to the delegate to freeze
 * Returns: The duplicated delegate which is added as a GC root
 */
void* freezeDelegate(void* dlg) nothrow
{
  auto dupDlg = GC.malloc((void delegate()).sizeof, GC.BlkAttr.NO_MOVE);
  *cast(void delegate()*)dupDlg = *cast(void delegate()*)dlg;
  ptrFreezeGC(dupDlg);
  return dupDlg;
}

/// A more appropriately named alias to thawDelegate for other pointer thaw purposes
alias thawPtrDestroyFunc = thawDelegate;

/**
 * Unfreeze a delegate which was frozen with `freezeDelegate`, allowing it to be garbage collected
 * Params:
 *   dlg = The C heap memory allocated delegate
 */
extern(C) void thawDelegate(void* dlg) nothrow
{
  gidAttachThread();
  ptrThawGC(dlg);
}

/**
 * Convert a D string to a zero terminated C string, with allocation parameter.
 * Params:
 *   malloc = Yes.Malloc if string is being transferred to C (use g_malloc), No.Malloc for D allocation (no transfer, the default)
 *   nullable = Yes.Nullable will return null for a null D string (an empty D string will result in an empty C string),
 *     No.Nullable results in an empty C string for a null D string (default)
 *   dstr = String to convert
 * Returns: Zero terminated C string (D or C allocation), can be null if nullable is set
 */
char* toCString(Flag!"Malloc" malloc = No.Malloc, Flag!"Nullable" nullable = No.Nullable)(string dstr) nothrow
{
  static if (nullable)
  {
    if (dstr is null)
      return null;
  }
  else
  {
    if (dstr is null)
      dstr = "";
  }

  static if (malloc)
  {
    char* cstr = cast(char*)gMalloc(dstr.length + 1);
    cstr[0 .. dstr.length] = dstr[];
    cstr[dstr.length] = '\0';
    return cstr;
  }
  else
    return cast(char*)dstr.toStringz;
}

/**
 * Convert a C string to a D string, with parameter to consume (free) the C string with g_free().
 * Params:
 *   cstr = Zero terminated C string
 *   free = Yes.Free to free the C string with g_free, No.Free to just copy it
 * Returns: The D string copy
 */
string fromCString(Flag!"Free" free = No.Free)(const(char)* cstr) nothrow
{
  if (!cstr)
    return null;

  string dstr = cstr[0 .. strlen(cstr)].dup;

  static if (free)
    g_free(cast(void*)cstr);

  return dstr;
}

/**
 * An alias for g_malloc0 for allocating memory for interfacing with glib.
 */
alias gMalloc = g_malloc0;

/**
 * Free a pointer allocated with malloc() but only if it is not null.
 */
alias gFree = g_free;

/**
 * Duplicate a zero terminate C string.
 * Params:
 *   s = The zero terminated string to duplicate
 * Returns: The duplicate string
 */
char* strdup(const(char)* s) nothrow
{
  if (!s)
    return null;

  auto len = strlen(s);

  auto dup = cast(char*)gMalloc(len + 1);
  dup[0 .. len] = s[0 .. len];
  return dup;
}

/**
 * Duplicate a struct type to a new gMalloc'd memory buffer.
 * Params:
 *   T = The struct type
 *   data = Pointer to the struct to duplicate
 * Returns: Pointer to a new duplicate structure allocated with gMalloc
 */
T* mallocDup(T)(T* data) nothrow
{
  auto dup = cast(T*)gMalloc(T.sizeof);
  *dup = *data;
  return dup;
}

/**
 * Template to copy a D array for use by C.
 * Params:
 *   T = The array type
 *   malloc = Yes.Malloc to use g_malloc() to allocate the array, No.Malloc to use D memory (defaults to No)
 *   zeroTerm = Yes.ZeroTerminated if the resulting array should be zero terminated (defaults to No)
 *   array = The array to copy
 * Returns: C array or null if array is empty
 */
T* arrayDtoC(T, Flag!"Malloc" malloc = No.Malloc, Flag!"ZeroTerm" zeroTerm = No.ZeroTerm)(T[] array) nothrow
{
  if (array.length == 0)
    return null;

  T* retArray;

  static if (malloc)
  {
    static if (zeroTerm)
    {
      retArray = cast(T*)gMalloc((array.length + 1) * T.sizeof);
      memset(cast(void*)&retArray[array.length], 0, T.sizeof);
    }
    else
      retArray = cast(T*)gMalloc(array.length * T.sizeof);
  }
  else // No.Malloc, local D allocation
  {
    static if (zeroTerm)
    {
      retArray = new T[array.length + 1].ptr;
      memset(&retArray[array.length], 0, T.sizeof); // Zero terminate
    }
    else
      retArray = new T[array.length].ptr;
  }

  static if (is(T : string))
  {
    foreach(i, elem; array)
      retArray[i] = toCString!(malloc)(array[i]);
  }
  else
    retArray[0 .. array.length] = array[0 .. $];

  return retArray;
}

/**
 * Convert a GLib GByteArray to a D array.
 * Params:
 *   ownership = The ownership of the GArray, None (default): do nothing with it, Container: free container only, Full: unref
 *   gByteArray = The GArray instance
 * Returns: D array of the given type
 */
ubyte[] gByteArrayToD(GidOwnership ownership = GidOwnership.None)(GByteArray* gByteArray) nothrow
{
  ubyte[] a;

  if (!gByteArray)
    return a;

  a.length = gByteArray.len;
  a[0 .. $] = gByteArray.data[0 .. gByteArray.len];

  static if (ownership != GidOwnership.None)
    g_byte_array_unref(gByteArray);

  return a;
}

/**
 * Convert a GLib GBytes to a D array.
 * Params:
 *   ownership = The ownership of the GBytes, None (default): do nothing with it, Container/Full: unref
 *   gBytes = The GBytes instance
 * Returns: D array of the given type
 */
ubyte[] gBytesToD(GidOwnership ownership = GidOwnership.None)(GBytes* gBytes) nothrow
{
  ubyte[] a;

  if (!gBytes)
    return a;

  a.length = g_bytes_get_size(gBytes);
  a[0 .. $] = (cast(ubyte*)g_bytes_get_data(gBytes, null))[0 .. a.length];

  static if (ownership != GidOwnership.None)
    g_bytes_unref(gBytes);

  return a;
}

/**
 * Convert a GLib GArray to a D array.
 * Params:
 *   T = The type of elements in the array
 *   ownership = The ownership of the GArray, None (default): do nothing with it, Container: free container only, Full: unref
 *   gArray = The GArray instance
 * Returns: D array of the given type
 */
T[] gArrayToD(T, GidOwnership ownership = GidOwnership.None)(GArray* gArray) nothrow
  if (containerTypeIsSupported!T)
{
  T[] a;

  if (!gArray)
    return a;

  assert(g_array_get_element_size(gArray) == containerTypeSize!T,
    "GArray element size " ~ g_array_get_element_size(gArray).to!string ~ " not equal to type " ~ T.stringof);

  a.length = gArray.len;

  static if (isTypeWrap!T) // Wrap structures are stored inline, the D objects copy them
    foreach (i; 0 .. gArray.len)
      a[i] = new T(cast(void*)&gArray.data[i * containerTypeSize!T], No.Take);
  else static if (!isTypeSimple!T && !is(T == void*) && !is(T == const(void)*))
    foreach (i; 0 .. gArray.len)
      a[i] = cToD!T((cast(void**)gArray.data)[i]);
  else
    a[0 .. $] = (cast(T*)gArray.data)[0 .. gArray.len];

  static if (ownership != GidOwnership.None)
    g_array_unref(gArray);

  return a;
}

/**
 * Convert a GLib GPtrArray to a D array.
 * Params:
 *   T = The type of elements in the pointer array
 *   ownership = The ownership of the GPtrArray, None (default): do nothing with it, Container: free container only, Full: unref
 *   ptrArray = The pointer array instance
 * Returns: D array of the given type
 */
T[] gPtrArrayToD(T, GidOwnership ownership = GidOwnership.None)(GPtrArray* ptrArray) nothrow
  if (containerTypeIsSupported!T)
{
  T[] a;

  if (!ptrArray)
    return a;

  a.length = ptrArray.len;

  foreach (i; 0 .. ptrArray.len)
    a[i] = cToD!T(ptrArray.pdata[i]);

  static if (ownership != GidOwnership.None)
    g_ptr_array_unref(ptrArray); // The array's own free func (if any) handles the items

  return a;
}

/**
 * Convert a GLib GList to a D array.
 * Params:
 *   T = The type of elements in the list
 *   ownership = The ownership of the GList, None (default): do nothing with it, Container: free list only, Full: free list and items
 *   list = The list
 * Returns: D array of the given type
 */
T[] gListToD(T, GidOwnership ownership = GidOwnership.None)(GList* list) nothrow
  if (containerTypeIsSupported!T)
{
  T[] a;

  for (auto n = list; n; )
  {
    a.length++;
    a[$ - 1] = cToD!T(n.data);

    static if (ownership == GidOwnership.Full && !is(T == void*) && !is(T == const(void)*))
      cValueFree!T(n.data);

    static if (ownership != GidOwnership.None)
    {
      auto tmp = n;
      n = g_list_remove_link(n, n);
      g_list_free_1(tmp);
    }
    else
      n = n.next;
  }

  return a;
}

/**
 * Convert a GLib GSList to a D array.
 * Params:
 *   T = The type of elements in the list
 *   ownership = The ownership of the GSList, None (default): do nothing with it, Container: free list only, Full: free list and items
 *   list = The list
 * Returns: D array of the given type
 */
T[] gSListToD(T, GidOwnership ownership = GidOwnership.None)(GSList* list) nothrow
  if (containerTypeIsSupported!T)
{
  T[] a;

  for (auto n = list; n; )
  {
    a.length++;
    a[$ - 1] = cToD!T(n.data);

    static if (ownership == GidOwnership.Full && !is(T == void*) && !is(T == const(void)*))
      cValueFree!T(n.data);

    static if (ownership != GidOwnership.None)
    {
      auto tmp = n;
      n = g_slist_remove_link(n, n);
      g_slist_free_1(tmp);
    }
    else
      n = n.next;
  }

  return a;
}

/**
 * Template to convert a GHashTable to a D associative array.
 *   `K`: The key D type
 *   `V`: The value D type
 *   `owned`: Set to true if caller takes ownership of hash (frees it), false to leave it alone (default)
 * Params:
 *   hash = The hash table to convert
 * Returns: The D associative array which is a copy of the data in hash
 */
V[K] gHashTableToD(K, V, GidOwnership ownership = GidOwnership.None)(GHashTable* hash) nothrow
  if (isHashTableKeyType!K && isHashTableValueType!V)
{
  GHashTableIter iter;
  void* key;
  void* value;
  V[K] map;

  if (!hash)
    return map;

  for (g_hash_table_iter_init(&iter, hash); g_hash_table_iter_next(&iter, &key, &value); )
  {
    static if (isHashTablePtrIntType!V)
      map[cToD!K(key)] = cast(V)cast(ptrdiff_t)value; // Integer/enum values are stored in the pointer (GINT_TO_POINTER)
    else
      map[cToD!K(key)] = cToD!V(value);
  }

  static if (ownership == GidOwnership.Container)
  {
    g_hash_table_steal_all(hash);
    g_hash_table_destroy(hash);
  }
  else static if (ownership == GidOwnership.Full)
    g_hash_table_unref(hash);

  return map;
}

/**
 * Template to convert a D ubyte array to a GByteArray for passing to C functions
 * Params:
 *   a = The D array
 * Returns: New GArray which should be freed with containerFree!() template (if ownership not taken by C code)
 */
GByteArray* gByteArrayFromD(ubyte[] a) nothrow
{
  auto gByteArray = g_byte_array_sized_new(cast(uint)a.length);

  if (a.length > 0)
    g_byte_array_append(gByteArray, a.ptr, cast(uint)a.length);

  return gByteArray;
}

/**
 * Template to convert a D ubyte array to a GBytes for passing to C functions
 * Params:
 *   a = The D array
 * Returns: New GBytes which should be freed with containerFree!() template (if ownership not taken by C code)
 */
GBytes* gBytesFromD(ubyte[] a) nothrow
{
  return g_bytes_new(cast(const(void)*)a.ptr, a.length);
}

/**
 * Template to convert a D array to a GArray for passing to C functions
 * Params:
 *   T = Type of the array values
 *   zeroTerminated = Set to true to enable zero termination in GArray (defaults to false)
 *   a = The D array
 * Returns: New GArray which should be freed with containerFree!() template (if ownership not taken by C code)
 */
GArray* gArrayFromD(T, bool zeroTerminated = false)(T[] a) nothrow
  if (containerTypeIsSupported!T)
{
  // Wrap structures are cleared, so that null D objects result in zeroed structures
  auto gArray = g_array_sized_new(zeroTerminated, isTypeWrap!T, containerTypeSize!T, cast(uint)a.length);

  static if (isTypeWrap!T) // Wrap structures are stored inline as shallow copies (pointer fields are borrowed)
  {
    g_array_set_size(gArray, cast(uint)a.length);

    foreach (i; 0 .. a.length)
      if (a[i])
        *cast(typeof(T._cInstance)*)&gArray.data[i * containerTypeSize!T] = *cast(typeof(T._cInstance)*)a[i]._cPtr;
  }
  else static if (!isTypeSimple!T && !is(T == void*) && !is(T == const(void)*))
  {
    extern(C) void clearFunc(void* elem) nothrow
    {
      cValueFree!T(*cast(void**)elem);
      *cast(void**)elem = null;
    }

    g_array_set_clear_func(gArray, &clearFunc);
    g_array_set_size(gArray, cast(uint)a.length);

    foreach (i; 0 .. a.length)
      dToC(a[i], cast(void*)&gArray.data[i * containerTypeSize!T]);
  }
  else
    g_array_append_vals(gArray, a.ptr, cast(uint)a.length);

  return gArray;
}

/**
 * Template to convert a D array to a GPtrArray for passing to C functions
 * Params:
 *   T = Type of the array values
 *   zeroTerminated = Set to true to enable zero termination in GPtrArray (defaults to false)
 *   a = The D array
 * Returns: New GPtrArray which should be freed with containerFree!() template (if ownership not taken by C code)
 */
GPtrArray* gPtrArrayFromD(T, bool zeroTerminated = false)(T[] a) nothrow
  if (containerTypeIsSupported!T)
{
  auto gPtrArray = g_ptr_array_new();

  static if (!is(T == void*) && !is(T == const(void)*))
  {
    extern(C) void clearFunc(void* elem) nothrow
    {
      cValueFree!T(elem);
    }

    g_ptr_array_set_free_func(gPtrArray, &clearFunc);
  }

  g_ptr_array_set_size(gPtrArray, cast(int)a.length);

  static if (!isTypeSimple!T)
  {
    foreach (i; 0 .. a.length)
      dToC(a[i], cast(void*)&gPtrArray.pdata[i]);
  }
  else
  {
    foreach (i; 0 .. a.length)
      gPtrArray.pdata[i] = g_memdup2(cast(void*)&a[i], T.sizeof);
  }

  static if (zeroTerminated)
    g_ptr_array_add(gPtrArray, null);

  return gPtrArray;
}

/**
 * Template to convert a D array to a GList for passing to C functions
 * Params:
 *   T = Type of the array values
 *   a = The D array
 * Returns: New GList which should be freed with containerFree!() template (if ownership not taken by C code)
 */
GList* gListFromD(T)(T[] a) nothrow
  if (containerTypeIsSupported!T && !isTypeSimple!T)
{
  GList* list;

  static if (!isTypeSimple!T)
  {
    foreach (i; 0 .. a.length)
    {
      list = g_list_prepend(list, null);
      dToC(a[i], cast(void*)&list.data);
    }
  }
  else
  {
    foreach (i; 0 .. a.length)
    {
      list = g_list_prepend(list, null);
      list.data = g_memdup2(cast(void*)&a[i], T.sizeof);
    }
  }

  return g_list_reverse(list); // Prepend and reverse for optimization purposes
}

/**
 * Template to convert a D array to a GSList for passing to C functions
 * Params:
 *   T = Type of the array values
 *   zeroTerminated = Set to true to enable zero termination in GArray (defaults to false)
 *   a = The D array
 * Returns: New GSList which should be freed with containerFree!() template (if ownership not taken by C code)
 */
GSList* gSListFromD(T)(T[] a) nothrow
  if (containerTypeIsSupported!T)
{
  GSList* list;

  static if (!isTypeSimple!T)
  {
    foreach (i; 0 .. a.length)
    {
      list = g_slist_prepend(list, null);
      dToC(a[i], cast(void*)&list.data);
    }
  }
  else
  {
    foreach (i; 0 .. a.length)
    {
      list = g_slist_prepend(list, null);
      list.data = g_memdup2(cast(void*)&a[i], T.sizeof);
    }
  }

  return g_slist_reverse(list); // Prepend and reverse for optimization purposes
}

/**
 * Convert a D map to a GHashTable.
 * Params:
 *   K = The key type
 *   V = The value type
 *   map = The D map
 * Returns: A newly allocated GHashTable.
 */
GHashTable* gHashTableFromD(K, V)(V[K] map) nothrow
  if (isHashTableKeyType!K && isHashTableValueType!V)
{
  GDestroyNotify valDestroyFunc;

  static if (is(V : gid.gobject2.object.ObjectWrap) || is(V == interface))
    valDestroyFunc = cast(GDestroyNotify)g_object_unref;
  else static if (is(V : string))
    valDestroyFunc = g_free;
  else static if (isTypeCopyableStruct!V)
  {
    static extern(C) void valFree(void* data) nothrow
    {
      cValueFree!V(data);
    }

    valDestroyFunc = &valFree;
  }

  GHashTable* hash;

  static if (is(K : string))
    hash = g_hash_table_new_full(g_str_hash, g_str_equal, g_free, valDestroyFunc);
  else
    hash = g_hash_table_new_full(g_direct_hash, g_direct_equal, null, valDestroyFunc);

  foreach (k; map.keys)
  {
    void* keyptr;
    void* valptr;

    dToC!K(k, &keyptr);

    static if (isHashTablePtrIntType!V)
      valptr = cast(void*)cast(ptrdiff_t)map[k]; // Store integer/enum values in the pointer (GINT_TO_POINTER)
    else
      dToC!V(map[k], &valptr);

    g_hash_table_insert(hash, keyptr, valptr);
  }

  return hash;
}

/**
 * Check if a type is supported as a GHashTable key type.
 * Params:
 *   K = The D key type
 * Returns: true if the type can be used as a hash table key
 */
bool isHashTableKeyType(K)() nothrow
{
  return is(K == string) || is(K == const(void)*);
}

/**
 * Check if a type is an integer or enum type which is stored directly in a GHashTable value pointer (GINT_TO_POINTER).
 * Params:
 *   V = The D value type
 * Returns: true if the value type is stored in the pointer
 */
bool isHashTablePtrIntType(V)() nothrow
{
  return (is(V == enum) || __traits(isIntegral, V)) && !is(V == bool) && V.sizeof <= (void*).sizeof;
}

/**
 * Check if a type is supported as a GHashTable value type.
 * Params:
 *   V = The D value type
 * Returns: true if the type can be used as a hash table value
 */
bool isHashTableValueType(V)() nothrow
{
  return is(V : gid.gobject2.object.ObjectWrap) || is(V == interface) || is(V == string) || is(V == void*)
    || (isTypeCopyableStruct!V && !isTypeWrap!V) || isHashTablePtrIntType!V;
}

/**
 * Check if a type is supported for the purpose of transforming between C and D containers
 * Params:
 *   T = The type to check
 * Returns: true if the type can be used for container C to/from D transformation
 */
bool containerTypeIsSupported(T)() nothrow
{
  return is(T : GidWrap) || is(T == interface) || is(T == string) || isTypeSimple!T || is(T == void*)
    || is(T == const(void)*);
}

/**
 * Get the size required for the type of an element for a container.
 * Params:
 *   T = The type
 * Returns: The element size in bytes
 */
uint containerTypeSize(T)() nothrow
  if (containerTypeIsSupported!T)
{
  static if (isTypeSimple!T)
    return T.sizeof;
  else static if (isTypeWrap!T) // Wrap structures are stored inline (GArray)
    return typeof(T._cInstance).sizeof;
  else
    return (void*).sizeof;
}

/**
 * Free a GLib container type.
 * Params:
 *   CT = The C struct type pointer of the container type
 *   T = The type of the item stored in the container
 *   ownership = The ownership of the container from the perspective of a called C function
 *     (None is the default and frees container and items, Container results in an assertion error, Full does nothing)
 *   container = The GLib C container pointer
 */
void containerFree(CT, T, GidOwnership ownership = GidOwnership.None)(CT container) nothrow
{
  static if (ownership == GidOwnership.Full)
    return;

  static assert(ownership != GidOwnership.Container, "gid.containerFree does not support GidOwnership.Container");

  static if (is(CT == GByteArray*))
    g_byte_array_unref(container);
  else static if (is(CT == GBytes*))
    g_bytes_unref(container);
  else static if (is(CT == GArray*))
    g_array_unref(container);
  else static if (is(CT == GPtrArray*))
    g_ptr_array_unref(container);
  else static if (is(CT == GList*))
  {
    for (auto n = container; n; )
    {
      auto tmp = n;
      n = n.next;
      cValueFree!T(tmp.data);
      g_list_free_1(tmp);
    }
  }
  else static if (is(CT == GSList*))
  {
    for (auto n = container; n; )
    {
      auto tmp = n;
      n = n.next;
      cValueFree!T(tmp.data);
      g_slist_free_1(tmp);
    }
  }
  else static if (is(CT == GHashTable*))
    g_hash_table_destroy(container);
  else
    static assert(0, "containerFree: unsupported container type " ~ CT.stringof);
}

/**
 * Check if a type is a structure wrapper which can be copied (Boxed, Reffed, Wrap or an Opaque type with a copy function)
 * Params:
 *   T = Type to check
 * Returns: true if T is a copyable structure wrapper type
 */
bool isTypeCopyableStruct(T)() nothrow
{
  static if (is(T : OpaqueWrapBase))
    return T._copyable;
  else
    return is(T : gid.gobject2.boxed.Boxed) || is(T : ReffedWrapBase) || is(T : StructWrapBase);
}

/**
 * Check if a type is an Opaque structure class without a copy function (see OpaqueWrap).
 * Opaque container elements are borrowed pointers, they are not duplicated or freed.
 * Params:
 *   T = Type to check
 * Returns: true if T is an Opaque structure class which can't be copied
 */
bool isTypeOpaque(T)() nothrow
{
  return is(T : OpaqueWrapBase) && !isTypeCopyableStruct!T;
}

/**
 * Check if a type is a Wrap structure class (non-boxed, non-reffed class wrapping an inline C structure).
 * Params:
 *   T = Type to check
 * Returns: true if T is a Wrap structure class
 */
bool isTypeWrap(T)() nothrow
{
  return is(T : StructWrapBase);
}

/**
 * Check if a type is considered a simple container type (can be copied directly)
 * Params:
 *   T = The D type to check
 * Returns: bool if type is considered simple
 */
bool isTypeSimple(T)() nothrow
{
  return isScalarType!T || is(T == struct) || is(T == union);
}

/**
* Template to copy a D value from a C value.
* Params:
*   T = The D value type
*   data = Pointer to the C value
* Returns: D value which is a copy of the C value
*/
T cToD(T)(void* data) nothrow
  if (containerTypeIsSupported!T)
{
  static if (is(T : gid.gobject2.object.ObjectWrap) || is(T == interface))
    return gid.gobject2.object.ObjectWrap._getDObject!T(data, No.Take);
  else static if (is(T == string))
    return fromCString(cast(const(char)*)data);
  else static if (is(T : GidWrap))
    return new T(data, No.Take);
  else static if (is(T == void*) || is(T == const(void)*))
    return data;
  else static if (isTypeSimple!T)
    return *(cast(T*)data);
  else
    assert(0);
}

/**
* Template to copy a C value from a D value.
* Params:
*   T = The D value type
*   val = The D value to copy
*   data = Pointer to the location to store the C value
*/
void dToC(T)(T val, void* data) nothrow
  if (containerTypeIsSupported!T)
{
  static if (is(T : GidWrap)) // Includes GObject interfaces, Opaque elements are borrowed pointers
    *(cast(void**)data) = val ? val._cPtr(isTypeOpaque!T ? No.Dup : Yes.Dup) : null;
  else static if (is(T == string))
    *cast(char**)data = toCString!(Yes.Malloc)(val); // Transfer the string to C (use g_malloc)
  else static if (is(T == void*) || is(T == const(void)*))
    *(cast(void**)data) = cast(void*)val;
  else static if (isTypeSimple!T)
    *(cast(T*)data) = val;
  else
    assert(0);
}

/**
 * Free a C value. The value type is defined by the equivalent D template type T. Does nothing if the type does not need to be freed.
 * Params:
 *   T = The D type counterpart
 *   data = Pointer to the C value
 */
void cValueFree(T)(void* data) nothrow
  if (containerTypeIsSupported!T)
{
  static if (is(T == interface))
    gid.gobject2.object.ObjectWrap._cFree(data);
  else static if (is(T : GidWrap))
  {
    static if (!isTypeOpaque!T) // Opaque container elements are borrowed
      T._cFree(data);
  }
  else static if (isBoxed!T) // Boxed D struct
    T._cFree(data);
  else static if (is(T : string) || isTypeSimple!T)
    gFree(data);
}

/**
 * Free a value in the GLib main context thread using a custom free function.
 * NOTE: This is necessary for many data types which expect to be freed in the main thread.
 * If we aren't in the main context thread, then call to freeCb() will be deferred to run in the C mainloop.
 * That won't happen, if the mainloop is not run again (such as on shutdown), resulting in leaks (preferable to crashing).
 *
 * Params:
 *   value = Pointer to the C value
 *   freeFunc = Function to call to free the data
 */
void cValueFreeInMainContext(void* value, GDestroyNotify freeFunc) nothrow
{
  alias CFreeFunc = extern(C) void function(void*) nothrow;

  struct ValueAndFunc
  {
    void* value;
    CFreeFunc freeFunc;
  }

  static extern(C) gboolean freeCb(void* data) nothrow
  {
    auto vaf = cast(ValueAndFunc*)data;
    vaf.freeFunc(vaf.value);
    gFree(vaf);
    return SOURCE_REMOVE;
  }

  if (!g_main_context_is_owner(g_main_context_default())) // Not in main context?
  {
    auto vaf = cast(ValueAndFunc*)gMalloc(ValueAndFunc.sizeof);
    vaf.value = value;
    vaf.freeFunc = cast(CFreeFunc)freeFunc;
    g_main_context_invoke(null, &freeCb, cast(void*)vaf); // Free later in main context
  }
  else
    (cast(CFreeFunc)freeFunc)(value); // Free now
}

/**
 * Check if a type is a boxed struct or class.
 * Params:
 *   T = The type to check
 * Returns: true if T is a Boxed class or a boxed D struct (a struct with a _getGType member)
 */
bool isBoxed(T)() nothrow
{
  static if (is(T == struct))
    return hasMember!(T, "_getGType");
  else
    return is(T : gid.gobject2.boxed.Boxed);
}

/**
 * Allocate a new C boxed type.
 * Params:
 *   CT = The transparent C struct type
 *   type = Boxed GType
 * Returns: New allocated pointer to the C boxed value
 */
CT* boxedNew(CT)(GType type) nothrow
{
  // There is no function for allocating a boxed value, so stack allocate it and then copy it.
  // NOTE: This could potentially result in a crash if a boxed copy function doesn't expect a zeroed instance.
  CT tmp;
  auto newBoxed = g_boxed_copy(type, cast(void*)&tmp); // Use g_boxed_copy() in case malloc is not used (such as g_slice)

  if (!newBoxed || newBoxed is &tmp) // A reference counted boxed type will return a pointer to tmp, malloc in that case
    newBoxed = gMalloc(CT.sizeof);

  return cast(CT*)newBoxed;
}

/**
  * Copy a C boxed value using g_boxed_copy.
  * Params:
  *   type = The boxed type
  *   cBoxed = The C boxed pointer
  * Returns: A copy of the boxed type (returns null if cBoxed is null)
  */
void* boxedCopy(GType type, void* cBoxed) nothrow
{
  return cBoxed ? g_boxed_copy(type, cBoxed) : null;
}

/**
  * Free a C boxed value using g_boxed_free.
  * Params:
  *   type = The boxed type
  *   cBoxed = The C boxed pointer (nothing is done if NULL)
  */
void boxedFree(GType type, void* cBoxed) nothrow
{
  if (cBoxed)
    g_boxed_free(type, cBoxed);
}

// User-replaceable callback exception handler
__gshared GidCallbackExceptionHandler gidCallbackExceptionHandler = &defaultCallbackExceptionHandler;

alias GidCallbackExceptionHandler = void function(Exception e, GidCallbackExceptionInfo info) nothrow;

/**
 * Context passed to exception handlers.
 * Empty in release builds for zero overhead.
 */
struct GidCallbackExceptionInfo
{
  version (Debug)
  {
    string context;
  }

  static GidCallbackExceptionInfo make(lazy string context) nothrow
  {
    version (Debug)
      return GidCallbackExceptionInfo(context);
    else
      return GidCallbackExceptionInfo();
  }
}

/**
 * Template helper to invoke the exception handler.
 * This is the recommended way to call it from your wrappers.
 * It handles debug/release logic and lazy context evaluation.
 */
void gidInvokeCallbackExceptionHandler(Exception e, lazy string context = null) nothrow
{
  auto info = GidCallbackExceptionInfo.make(context);
  gidCallbackExceptionHandler(e, info);
}

// Default handler
void defaultCallbackExceptionHandler(Exception e, GidCallbackExceptionInfo info) nothrow
{
  import std.stdio : stderr;

  try
  {
    version (Debug)
      stderr.writeln("Unhandled exception in giD user callback [", info.context, "]: ", e);
    else
      stderr.writeln("Unhandled exception in giD user callback: ", e.msg);
  }
  catch (Exception)
  {
  }
}

/**
 * Set custom handler (null resets to default)
 */
void setCallbackExceptionHandler(GidCallbackExceptionHandler handler) nothrow
{
  gidCallbackExceptionHandler = (handler !is null) ? handler : &defaultCallbackExceptionHandler;
}
