/// Module for [Bytes] class
module gid.glib2.bytes;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.c.functions;
import gid.glib2.c.types;
import gid.glib2.types;
import gid.gobject2.boxed;

/**
    A simple reference counted data type representing an immutable sequence of
    zero or more bytes from an unspecified origin.
    
    The purpose of a [gid.glib2.bytes.Bytes] is to keep the memory region that it holds
    alive for as long as anyone holds a reference to the bytes.  When
    the last reference count is dropped, the memory is released. Multiple
    unrelated callers can use byte data in the [gid.glib2.bytes.Bytes] without coordinating
    their activities, resting assured that the byte data will not change or
    move while they hold a reference.
    
    A [gid.glib2.bytes.Bytes] can come from many different origins that may have
    different procedures for freeing the memory region.  Examples are
    memory from `func@GLib.malloc`, from memory slices, from a
    [gid.glib2.mapped_file.MappedFile] or memory from other allocators.
    
    [gid.glib2.bytes.Bytes] work well as keys in [gid.glib2.hash_table.HashTable]. Use
    [gid.glib2.bytes.Bytes.equal] and [gid.glib2.bytes.Bytes.hash] as parameters to
    [gid.glib2.hash_table.HashTable.new_] or [gid.glib2.hash_table.HashTable.newFull].
    [gid.glib2.bytes.Bytes] can also be used as keys in a [gid.glib2.tree.Tree] by passing the
    [gid.glib2.bytes.Bytes.compare] function to [gid.glib2.tree.Tree.new_].
    
    The data pointed to by this bytes must not be modified. For a mutable
    array of bytes see [gid.glib2.byte_array.ByteArray]. Use
    [gid.glib2.bytes.Bytes.unrefToArray] to create a mutable array for a [gid.glib2.bytes.Bytes]
    sequence. To create an immutable [gid.glib2.bytes.Bytes] from a mutable
    [gid.glib2.byte_array.ByteArray], use the [gid.glib2.byte_array.ByteArray.freeToBytes]
    function.
*/
@gidGir("Bytes")
class Bytes : gid.gobject2.boxed.BoxedWrap!(g_bytes_get_type)
{

  /** */
  this(void* ptr, Flag!"Take" take) nothrow
  {
    super(ptr, take);
  }

  /** Returns `this`, for use in `with` statements. */
  override Bytes self() nothrow
  {
    return this;
  }

  /**
      Creates a new [gid.glib2.bytes.Bytes] from data.
      
      data is copied. If size is 0, data may be `NULL`.
      
      As an optimization, [gid.glib2.bytes.Bytes.new_] may avoid an extra allocation by
      copying the data within the resulting bytes structure if sufficiently small
      (since GLib 2.84).
  
      Params:
        data = the data to be used for the bytes
      Returns: a new [gid.glib2.bytes.Bytes]
  */
  this(ubyte[] data = null) nothrow
  {
    GBytes* _cretval;
    size_t _size;
    if (data)
      _size = cast(size_t)data.length;

    auto _data = cast(ubyte*)data.ptr;
    _cretval = g_bytes_new(_data, _size);
    this(_cretval, Yes.Take);
  }

  /**
      Creates a [gid.glib2.bytes.Bytes] which is a subsection of another [gid.glib2.bytes.Bytes].
      
      The offset + length may not be longer than the size of bytes.
      
      A reference to bytes will be held by the newly created [gid.glib2.bytes.Bytes] until
      the byte data is no longer needed.
      
      Since 2.56, if offset is 0 and length matches the size of bytes, then
      bytes will be returned with the reference count incremented by 1. If bytes
      is a slice of another [gid.glib2.bytes.Bytes], then the resulting [gid.glib2.bytes.Bytes] will reference
      the same [gid.glib2.bytes.Bytes] instead of bytes. This allows consumers to simplify the
      usage of [gid.glib2.bytes.Bytes] when asynchronously writing to streams.
  
      Params:
        bytes = a [gid.glib2.bytes.Bytes]
        offset = offset which subsection starts at
        length = length of subsection
      Returns: a new [gid.glib2.bytes.Bytes]
  */
  static gid.glib2.bytes.Bytes newFromBytes(gid.glib2.bytes.Bytes bytes, size_t offset, size_t length) nothrow
  {
    GBytes* _cretval;
    _cretval = g_bytes_new_from_bytes(bytes ? cast(GBytes*)bytes._cPtr(No.Dup) : null, offset, length);
    auto _retval = _cretval ? new gid.glib2.bytes.Bytes(cast(void*)_cretval, Yes.Take) : null;
    return _retval;
  }

  /**
      Compares the two [gid.glib2.bytes.Bytes] values.
      
      This function can be used to sort [gid.glib2.bytes.Bytes] instances in lexicographical
      order.
      
      If bytes1 and bytes2 have different length but the shorter one is a
      prefix of the longer one then the shorter one is considered to be less than
      the longer one. Otherwise the first byte where both differ is used for
      comparison. If bytes1 has a smaller value at that position it is
      considered less, otherwise greater than bytes2.
  
      Params:
        bytes2 = a pointer to a [gid.glib2.bytes.Bytes] to compare with bytes1
      Returns: a negative value if bytes1 is less than bytes2, a positive value
          if bytes1 is greater than bytes2, and zero if bytes1 is equal to bytes2
  */
  int compare(gid.glib2.bytes.Bytes bytes2) nothrow
  {
    int _retval;
    _retval = g_bytes_compare(cast(GBytes*)this._cPtr, bytes2 ? cast(GBytes*)bytes2._cPtr(No.Dup) : null);
    return _retval;
  }

  /**
      Compares the two [gid.glib2.bytes.Bytes] values being pointed to and returns
      `TRUE` if they are equal.
      
      This function can be passed to [gid.glib2.hash_table.HashTable.new_] as the
      key_equal_func parameter, when using non-`NULL` [gid.glib2.bytes.Bytes] pointers as keys in
      a [gid.glib2.hash_table.HashTable].
  
      Params:
        bytes2 = a pointer to a [gid.glib2.bytes.Bytes] to compare with bytes1
      Returns: `TRUE` if the two keys match.
  */
  bool equal(gid.glib2.bytes.Bytes bytes2) nothrow
  {
    bool _retval;
    _retval = cast(bool)g_bytes_equal(cast(GBytes*)this._cPtr, bytes2 ? cast(GBytes*)bytes2._cPtr(No.Dup) : null);
    return _retval;
  }

  /**
      Get the byte data in the [gid.glib2.bytes.Bytes].
      
      This data should not be modified.
      
      This function will always return the same pointer for a given [gid.glib2.bytes.Bytes].
      
      `NULL` may be returned if size is 0. This is not guaranteed, as the [gid.glib2.bytes.Bytes]
      may represent an empty string with data non-`NULL` and size as 0. `NULL`
      will not be returned if size is non-zero.
      Returns: a pointer to the byte data
  */
  ubyte[] getData() nothrow
  {
    const(void)* _cretval;
    size_t _cretlength;
    _cretval = g_bytes_get_data(cast(GBytes*)this._cPtr, &_cretlength);
    ubyte[] _retval;

    if (_cretval)
    {
      _retval = cast(ubyte[])_cretval[0 .. _cretlength].dup;
    }
    return _retval;
  }

  /**
      Borrowed read-only [gid.core.wrap.DataView] version of [getData] without copying the underlying data.
      Keeps this object alive while the view exists.
      Returns: a pointer to the byte data
  */
  gid.core.wrap.DataView!(const(ubyte)) getDataView() nothrow
  {
    const(void)* _cretval;
    size_t _cretlength;
    _cretval = g_bytes_get_data(cast(GBytes*)this._cPtr, &_cretlength);
    gid.core.wrap.DataView!(const(ubyte)) _retval;

    if (_cretval)
    {
      _retval = gid.core.wrap.DataView!(const(ubyte))((cast(const(ubyte)*)_cretval)[0 .. _cretlength], this);
    }
    return _retval;
  }

  /**
      Gets a pointer to a region in bytes.
      
      The region starts at offset many bytes from the start of the data
      and contains n_elements many elements of element_size size.
      
      n_elements may be zero, but element_size must always be non-zero.
      Ideally, element_size is a static constant (eg: `sizeof` a struct).
      
      This function does careful bounds checking (including checking for
      arithmetic overflows) and returns a non-`NULL` pointer if the
      specified region lies entirely within the bytes. If the region is
      in some way out of range, or if an overflow has occurred, then `NULL`
      is returned.
      
      Note: it is possible to have a valid zero-size region. In this case,
      the returned pointer will be equal to the base pointer of the data of
      bytes, plus offset.  This will be non-`NULL` except for the case
      where bytes itself was a zero-sized region.  Since it is unlikely
      that you will be using this function to check for a zero-sized region
      in a zero-sized bytes, `NULL` effectively always means ‘error’.
  
      Params:
        elementSize = a non-zero element size
        offset = an offset to the start of the region within the bytes
        nElements = the number of elements in the region
      Returns: the requested region, or `NULL` in case of an error
  */
  const(void)* getRegion(size_t elementSize, size_t offset, size_t nElements) nothrow
  {
    auto _retval = g_bytes_get_region(cast(GBytes*)this._cPtr, elementSize, offset, nElements);
    return _retval;
  }

  /**
      Get the size of the byte data in the [gid.glib2.bytes.Bytes].
      
      This function will always return the same value for a given [gid.glib2.bytes.Bytes].
      Returns: the size
  */
  size_t getSize() nothrow
  {
    size_t _retval;
    _retval = g_bytes_get_size(cast(GBytes*)this._cPtr);
    return _retval;
  }

  /**
      Creates an integer hash code for the byte data in the [gid.glib2.bytes.Bytes].
      
      This function can be passed to [gid.glib2.hash_table.HashTable.new_] as the
      key_hash_func parameter, when using non-`NULL` [gid.glib2.bytes.Bytes] pointers as keys in
      a [gid.glib2.hash_table.HashTable].
      Returns: a hash value corresponding to the key.
  */
  uint hash() nothrow
  {
    uint _retval;
    _retval = g_bytes_hash(cast(GBytes*)this._cPtr);
    return _retval;
  }

  /**
      Unreferences the bytes, and returns a new mutable [gid.glib2.byte_array.ByteArray]
      containing the same byte data.
      
      As an optimization, the byte data is transferred to the array without copying
      if this was the last reference to bytes and bytes was created with
      [gid.glib2.bytes.Bytes.new_], [gid.glib2.bytes.Bytes.newTake] or
      [gid.glib2.byte_array.ByteArray.freeToBytes] and the buffer was larger than the size
      [gid.glib2.bytes.Bytes] may internalize within its allocation. In all other cases
      the data is copied.
      
      Do not use it if bytes contains more than `G_MAXUINT`
      bytes. [gid.glib2.byte_array.ByteArray] stores the length of its data in `guint`,
      which may be shorter than [gid.gobject2.types.size_t], that bytes is using.
      Returns: a new mutable [gid.glib2.byte_array.ByteArray] containing
          the same byte data
  */
  ubyte[] unrefToArray() nothrow
  {
    GByteArray* _cretval;
    _cretval = g_bytes_unref_to_array(cast(GBytes*)this._cPtr(Yes.Dup));
    auto _retval = gByteArrayToD(cast(GByteArray*)_cretval);
    return _retval;
  }

  /**
      Unreferences the bytes, and returns a pointer the same byte data
      contents.
      
      As an optimization, the byte data is returned without copying if this was
      the last reference to bytes and bytes was created with
      [gid.glib2.bytes.Bytes.new_], [gid.glib2.bytes.Bytes.newTake] or
      [gid.glib2.byte_array.ByteArray.freeToBytes] and the buffer was larger than the size
      [gid.glib2.bytes.Bytes] may internalize within its allocation. In all other cases
      the data is copied.
      Returns: a pointer to the same byte data, which should be freed with `funcGLib.free`
  */
  ubyte[] unrefToData() nothrow
  {
    void* _cretval;
    size_t _cretlength;
    _cretval = g_bytes_unref_to_data(cast(GBytes*)this._cPtr(Yes.Dup), &_cretlength);
    ubyte[] _retval;

    if (_cretval)
    {
      _retval = cast(ubyte[])_cretval[0 .. _cretlength].dup;
      gFree(cast(void*)_cretval);
    }
    return _retval;
  }
}
