//!class DigVfunc pre
//!kind DigVfunc Namespace
//!inhibit init funcs imports

/**
 * `@digVirtual` and the helpers that add new virtual methods to the class struct of a D class (see DigSubclass).
 */
import std.traits : OriginalType, Parameters, ReturnType, hasUDA, isFloatingPoint, isIntegral;
import std.meta : staticMap;

import gid.gobject2.c.functions : g_type_check_instance_is_a, g_type_interface_peek;
import gid.gobject2.c.types : GObject, GTypeClass, GTypeInstance;

/**
 * Marks a method of a D class as a new virtual method of its GObject type (a "vfunc"), which C code and other
 * language bindings can override by setting a function pointer in the class struct.
 *
 * The method is named `vfunc` followed by a name that starts in upper case, for example `vfuncDoThing`, and it is the
 * default implementation. The class gets a public method `doThing` that calls the implementation of the type of
 * the object. A D subclass overrides the method with `override`, and `super.vfuncDoThing(...)` chains up.
 * Code written in another language overrides the vfunc by setting the function pointer of the class struct.
 *
 * ---
 * class Shape : ObjectWrap
 * {
 *   mixin DigSubclass;
 *
 *   @digVirtual protected double vfuncArea() { return 0; }
 * }
 *
 * class Square : Shape
 * {
 *   mixin DigSubclass;
 *
 *   override protected double vfuncArea() { return side * side; }
 * }
 *
 * double a = shape.area(); // Calls the implementation of the subclass
 * ---
 *
 * The class struct of a type with `@digVirtual` methods is the class struct of the parent type followed by one function
 * pointer per method, in the order of declaration: `void*`-aligned `ReturnType function(Instance* self, Params...)`,
 * with the instance first and with `gboolean` for `bool`, `char*` for `string`, and `GObject*` for objects.
 *
 * Supported types: parameters can be `bool`, integers, `float`, `double`, enums, `string`, and `ObjectWrap` classes.
 * The return type can be `void`, `bool`, an integer, `float`, `double`, or an enum. Parameters can't be `ref`, `out`
 * or `lazy`. Strings and objects are not owned by the callee, as for `const` parameters of C functions.
 */
struct digVirtual {}

// Placeholder for "no @digVirtual overload"
private struct _DNoVirtualFn {}

// First overload of a method that is marked @digVirtual and is not an override
private template _dFirstVirtualFn(fns...)
{
  static if (fns.length == 0)
    alias _dFirstVirtualFn = _DNoVirtualFn;
  else static if (hasUDA!(fns[0], digVirtual) && !__traits(isOverrideFunction, fns[0]))
    alias _dFirstVirtualFn = fns[0];
  else
    alias _dFirstVirtualFn = _dFirstVirtualFn!(fns[1 .. $]);
}

/**
 * True if T declares a method named mem that is marked @digVirtual (see DigSubclass)
 */
template _isDVirtualMember(T, string mem)
{
  static if (mem.length == 0 || mem == "this" || mem == "~this" || !__traits(compiles, __traits(getOverloads, T, mem, true)))
    enum bool _isDVirtualMember = false;
  else
    enum bool _isDVirtualMember = !__traits(isSame, _dFirstVirtualFn!(__traits(getOverloads, T, mem, true)), _DNoVirtualFn);
}

// The @digVirtual method
package alias _dVirtualFn(T, string mem) = _dFirstVirtualFn!(__traits(getOverloads, T, mem, true));

/**
 * Argument types of a @digVirtual method
 */
alias _dVfuncParams(T, string mem) = Parameters!(_dVirtualFn!(T, mem));

/**
 * Return type of a @digVirtual method
 */
alias _dVfuncReturn(T, string mem) = ReturnType!(_dVirtualFn!(T, mem));

/**
 * Name of the public method that calls a @digVirtual method (`vfuncDoThing` has the invoker `doThing`)
 */
static string _dVfuncInvokerName(string mem) pure nothrow
{
  assert(mem.length > 5 && mem[0 .. 5] == "vfunc" && mem[5] >= 'A' && mem[5] <= 'Z',
    "@digVirtual method " ~ mem ~ " must be named vfunc followed by a name that starts in upper case");

  return cast(char)(mem[5] - 'A' + 'a') ~ mem[6 .. $];
}

// C type of a parameter or return type of a vfunc function pointer
private template _dVfuncCType(PT)
{
  static if (is(PT == bool))
    alias _dVfuncCType = int; // gboolean
  else static if (is(PT == byte) || is(PT == ubyte) || is(PT == short) || is(PT == ushort) || is(PT == int)
      || is(PT == uint) || is(PT == long) || is(PT == ulong) || is(PT == float) || is(PT == double))
    alias _dVfuncCType = PT;
  else static if (is(PT == enum))
    alias _dVfuncCType = OriginalType!PT;
  else static if (is(PT == string))
    alias _dVfuncCType = const(char)*;
  else static if (is(PT : imported!"gid.gobject2.object".ObjectWrap))
    alias _dVfuncCType = GObject*;
  else
    static assert(0, "Type " ~ PT.stringof ~ " is not supported by @digVirtual, use bool, integers, float, double,"
      ~ " enums, string, or ObjectWrap classes");
}

/// Argument types of the vfunc function pointer after the instance
alias _dVfuncCParams(T, string mem) = staticMap!(_dVfuncCType, _dVfuncParams!(T, mem));

/// Return type of the vfunc function pointer
template _dVfuncCReturn(T, string mem)
{
  alias R = _dVfuncReturn!(T, mem);

  static if (is(R == void))
    alias _dVfuncCReturn = void;
  else static if (is(R == bool) || is(R == enum) || isIntegral!R || isFloatingPoint!R)
    alias _dVfuncCReturn = _dVfuncCType!R;
  else
    static assert(0, "Return type " ~ R.stringof ~ " of " ~ T.stringof ~ "." ~ mem ~ " is not supported by"
      ~ " @digVirtual, use void, bool, integers, float, double, or an enum");
}

/// Value returned when no implementation is called (0 also for floating point types, whose init is NaN)
template _dVfuncZero(R)
{
  static if (isFloatingPoint!R)
    enum R _dVfuncZero = 0;
  else
    enum R _dVfuncZero = R.init;
}

// D value to C value (argument of a call through the class struct, or return value of a trampoline)
private static auto _dVfuncToC(PT)(PT val)
{
  static if (is(PT == bool))
    return val ? 1 : 0;
  else static if (is(PT == enum))
    return cast(OriginalType!PT)val;
  else static if (is(PT == string))
  {
    import std.string : toStringz;
    return val is null ? null : val.toStringz; // null stays null
  }
  else static if (is(PT : imported!"gid.gobject2.object".ObjectWrap))
    return val ? cast(GObject*)val._cPtr : null;
  else
    return val;
}

// C value to D value (argument of a trampoline, or return value of a call through the class struct)
private static PT _dVfuncFromC(PT, CT)(CT val)
{
  static if (is(PT == bool))
    return val != 0;
  else static if (is(PT == enum))
    return cast(PT)val;
  else static if (is(PT == string))
    return imported!"gid.core.utils".fromCString(val);
  else static if (is(PT : imported!"gid.gobject2.object".ObjectWrap))
    return imported!"gid.gobject2.object".ObjectWrap._getDObject!PT(cast(void*)val, imported!"std.typecons".No.Take);
  else
    return val;
}

// Offset of the function pointer of a @digVirtual method of T from the start of the class struct. The slots of T follow
// the class struct of its parent type. The start is set when the GType of T is registered.
private template _dVfuncBase(T)
{
  static __gshared size_t _dVfuncBase;
}

/**
 * Names of the @digVirtual methods declared by T, in order of declaration
 */
template _dVfuncMembers(T)
{
  enum string[] _dVfuncMembers = ()
  {
    string[] names;

    static foreach (mem; __traits(derivedMembers, T))
    {
      static if (_isDVirtualMember!(T, mem))
        names ~= mem;
    }

    return names;
  }();
}

private static size_t _dVfuncOffset(T, string mem)() nothrow
{
  enum idx = ()
  {
    size_t i;

    foreach (j, m; _dVfuncMembers!T)
    {
      if (m == mem)
        i = j;
    }

    return i;
  }();

  return _dVfuncBase!T + idx * (void*).sizeof;
}

/**
 * Number of @digVirtual methods declared by T
 */
enum size_t _dVfuncCount(T) = _dVfuncMembers!T.length;

/**
 * Class struct size of T given the size of the class struct of its parent: the slots follow the parent's class struct.
 * Sets the position of the slots. The size of the parent if T has no @digVirtual methods.
 */
package static uint _dVfuncClassSize(T)(uint parentSize) nothrow
{
  static if (_dVfuncCount!T == 0)
    return parentSize;
  else
  {
  enum ptrSize = (void*).sizeof;
  auto base = (parentSize + ptrSize - 1) & ~(ptrSize - 1);
  _dVfuncBase!T = base;
  return cast(uint)(base + _dVfuncCount!T * ptrSize);
  }
}

/**
 * Call a @digVirtual method through the class struct of the object (or its interface struct if T is an interface), so
 * that implementations in other languages are used. Returns 0 (or the init value) if the slot is not set.
 */
static _dVfuncReturn!(T, mem) _dVfuncInvoke(T, string mem)(T self, _dVfuncParams!(T, mem) args)
{
  alias R = _dVfuncReturn!(T, mem);
  alias CR = _dVfuncCReturn!(T, mem);
  alias Fn = extern(C) CR function(GObject*, _dVfuncCParams!(T, mem)) nothrow;

  auto obj = cast(GObject*)(cast(imported!"gid.gobject2.object".ObjectWrap)self)._cPtr;
  auto klass = (cast(GTypeInstance*)obj).gClass;

  static if (is(T == interface)) // Slots are in the interface struct of the class of the object
    void* vtable = g_type_interface_peek(klass, T._getGType());
  else
    void* vtable = klass;

  auto fn = vtable ? *cast(Fn*)(cast(ubyte*)vtable + _dVfuncOffset!(T, mem)) : null;

  static if (is(R == void))
  {
    if (!fn)
      return;
  }
  else
  {
    if (!fn)
      return _dVfuncZero!R;
  }

  imported!"std.typecons".Tuple!(_dVfuncCParams!(T, mem)) cparams;

  static foreach (i, PT; _dVfuncParams!(T, mem))
    cparams[i] = _dVfuncToC(args[i]);

  static if (is(R == void))
    fn(obj, cparams[]);
  else
    return _dVfuncFromC!R(fn(obj, cparams[]));
}

// Function pointer of a class or interface struct, that calls the method of the D object
private static extern(C) _dVfuncCReturn!(T, mem) _dVfuncTrampoline(T, string mem)(GObject* obj,
  _dVfuncCParams!(T, mem) cargs) nothrow
{
  import gid.core.utils : gidInvokeCallbackExceptionHandler;
  import std.typecons : Tuple;

  imported!"gid.core.utils".gidAttachThread();

  alias P = _dVfuncParams!(T, mem);
  alias R = _dVfuncReturn!(T, mem);
  enum where = T.stringof ~ "." ~ mem;
  static if (is(T == interface))
    enum impl = mem; // Public interface method, implemented by the D class
  else
    enum impl = "_gidVfuncImpl_" ~ _dVfuncInvokerName(mem);

  auto self = imported!"gid.gobject2.object".ObjectWrap._vfuncDObject!T(obj);

  if (self)
  {
    try
    {
      Tuple!P params;

      static foreach (i, PT; P)
        params[i] = _dVfuncFromC!PT(cargs[i]);

      static if (is(R == void))
        __traits(getMember, self, impl)(params[]);
      else
        return _dVfuncToC(__traits(getMember, self, impl)(params[]));
    }
    catch (Exception e)
      imported!"gid.core.utils".gidInvokeCallbackExceptionHandler(e, where);
  }

  static if (!is(R == void))
    return _dVfuncZero!(_dVfuncCReturn!(T, mem));
}

/**
 * Install the trampolines of the @digVirtual methods of T into its class struct, or into an interface struct if T is an
 * interface (see DigSubclass and DigInterface). No-op if T has none.
 */
package static void _installDVfuncs(T)(void* klass) nothrow
{
  static foreach (mem; _dVfuncMembers!T)
    *cast(void**)(cast(ubyte*)klass + _dVfuncOffset!(T, mem)) = cast(void*)&_dVfuncTrampoline!(T, mem);
}

/**
 * Exported C invoker of a @digVirtual method of a DigObjectExport class or DigInterfaceExport interface (see
 * _GObjectExportVfuncInvoker): calls the function pointer of the class struct (or interface struct) of the instance,
 * so that implementations in C, D or other languages are used. The arguments and return value are already C values.
 * Returns 0 (or does nothing) if the slot is not set, and logs a critical error if self is not an instance of T, as
 * GObject C functions do.
 */
static _dVfuncCReturn!(T, mem) _dVfuncCInvoke(T, string mem)(GObject* self, _dVfuncCParams!(T, mem) args) nothrow
{
  import gid.glib2.c.functions : g_return_if_fail_warning;

  alias CR = _dVfuncCReturn!(T, mem);
  alias Fn = extern(C) CR function(GObject*, _dVfuncCParams!(T, mem)) nothrow;
  enum where = T.stringof ~ "." ~ _dVfuncInvokerName(mem) ~ "\0";

  imported!"gid.core.utils".gidAttachThread(); // Registering the GType allocates D memory
  auto gtype = T._getGType();

  if (!self || !gtype || !g_type_check_instance_is_a(cast(GTypeInstance*)self, gtype))
  {
    g_return_if_fail_warning("Gid", where.ptr, "self is an instance of the type\0".ptr);

    static if (!is(CR == void))
      return _dVfuncZero!CR;
    else
      return;
  }

  auto klass = (cast(GTypeInstance*)self).gClass;

  static if (is(T == interface)) // Slots are in the interface struct of the class of the object
    void* vtable = g_type_interface_peek(klass, gtype);
  else
    void* vtable = klass;

  auto fn = vtable ? *cast(Fn*)(cast(ubyte*)vtable + _dVfuncOffset!(T, mem)) : null;

  static if (is(CR == void))
  {
    if (fn)
      fn(self, args);
  }
  else
    return fn ? fn(self, args) : _dVfuncZero!CR;
}

/**
 * Adds the exported C invoker `<symbolBase>_<invoker>` of the @digVirtual method mem of the DigObjectExport class or
 * DigInterfaceExport interface T (for example `mylib_shape_area` for `vfuncArea` of `MylibShape`). Its first
 * parameter is the instance, followed by the C types of the arguments (see digVirtual).
 */
mixin template _GObjectExportVfuncInvoker(T, string mem, string symbolBase)
{
  mixin("pragma(mangle, \"" ~ symbolBase ~ "_" ~ imported!"gid.gobject2.dig"._snakeCaseName(
    imported!"gid.gobject2.dig_vfunc"._dVfuncInvokerName(mem)) ~ "\") export extern(C) static"
    ~ " imported!\"gid.gobject2.dig_vfunc\"._dVfuncCReturn!(T, \"" ~ mem ~ "\") _gidExportInvoker_" ~ mem
    ~ "(imported!\"gid.gobject2.c.types\".GObject* self, imported!\"gid.gobject2.dig_vfunc\"._dVfuncCParams!(T, \""
    ~ mem ~ "\") args) nothrow { return imported!\"gid.gobject2.dig_vfunc\"._dVfuncCInvoke!(T, \"" ~ mem
    ~ "\")(self, args); }");
}
