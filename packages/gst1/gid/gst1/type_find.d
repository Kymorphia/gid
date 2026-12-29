/// Module for [TypeFind] class
module gid.gst1.type_find;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.boxed;
import gid.gst1.c.functions;
import gid.gst1.c.types;
import gid.gst1.caps;
import gid.gst1.plugin;
import gid.gst1.types;

/**
    The following functions allow you to detect the media type of an unknown
    stream.
*/
@gidGir("TypeFind")
class TypeFind : gid.gobject2.boxed.BoxedWrap!(gst_type_find_get_type)
{
  /**
      Create a `type_find.TypeFind` boxed type.
  */
  this() nothrow
  {
    super(boxedNew!GstTypeFind(_getGType), Yes.Take);
  }

  /** */
  this(void* ptr, Flag!"Take" take) nothrow
  {
    super(ptr, take);
  }

  /** Returns `this`, for use in `with` statements. */
  override TypeFind self() nothrow
  {
    return this;
  }

  /** Function alias for field `peekFunc` */
  alias PeekFuncFuncType = extern(C) const(ubyte)* function(void* data, long offset, uint size);

  /**
      Get `peekFunc` field.
      Returns: Method to peek data.
  */
  @property PeekFuncFuncType peekFunc() nothrow
  {
    return (cast(GstTypeFind*)this._cPtr).peekFunc;
  }

  /** Function alias for field `suggestFunc` */
  alias SuggestFuncFuncType = extern(C) void function(void* data, uint probability, GstCaps* caps);

  /**
      Get `suggestFunc` field.
      Returns: Method to suggest #GstCaps with a given probability.
  */
  @property SuggestFuncFuncType suggestFunc() nothrow
  {
    return (cast(GstTypeFind*)this._cPtr).suggestFunc;
  }

  /** Function alias for field `getLengthFunc` */
  alias GetLengthFuncFuncType = extern(C) ulong function(void* data);

  /**
      Get `getLengthFunc` field.
      Returns: Returns the length of current data.
  */
  @property GetLengthFuncFuncType getLengthFunc() nothrow
  {
    return (cast(GstTypeFind*)this._cPtr).getLengthFunc;
  }

  /**
      Get the length of the data stream.
      Returns: The length of the data stream, or 0 if it is not available.
  */
  ulong getLength() nothrow
  {
    ulong _retval;
    _retval = gst_type_find_get_length(cast(GstTypeFind*)this._cPtr);
    return _retval;
  }

  /**
      Returns the size bytes of the stream to identify beginning at offset. If
      offset is a positive number, the offset is relative to the beginning of the
      stream, if offset is a negative number the offset is relative to the end of
      the stream. The returned memory is valid until the typefinding function
      returns and must not be freed.
  
      Params:
        offset = The offset
        size = The number of bytes to return
      Returns: the
            requested data, or null if that data is not available.
  */
  ubyte[] peek(long offset, uint size) nothrow
  {
    const(ubyte)* _cretval;
    _cretval = gst_type_find_peek(cast(GstTypeFind*)this._cPtr, offset, size);
    ubyte[] _retval;

    if (_cretval)
    {
      _retval = cast(ubyte[])_cretval[0 .. size].dup;
    }
    return _retval;
  }

  /**
      Borrowed read-only [gid.core.wrap.DataView] version of [peek] without copying the underlying data.
      Keeps this object alive while the view exists.
  
      Params:
        offset = The offset
        size = The number of bytes to return
      Returns: the
            requested data, or null if that data is not available.
  */
  gid.core.wrap.DataView!(const(ubyte)) peekView(long offset, uint size) nothrow
  {
    const(ubyte)* _cretval;
    _cretval = gst_type_find_peek(cast(GstTypeFind*)this._cPtr, offset, size);
    gid.core.wrap.DataView!(const(ubyte)) _retval;

    if (_cretval)
    {
      _retval = gid.core.wrap.DataView!(const(ubyte))((cast(const(ubyte)*)_cretval)[0 .. size], this);
    }
    return _retval;
  }

  /**
      If a #GstTypeFindFunction calls this function it suggests the caps with the
      given probability. A #GstTypeFindFunction may supply different suggestions
      in one call.
      It is up to the caller of the #GstTypeFindFunction to interpret these values.
  
      Params:
        probability = The probability in percent that the suggestion is right
        caps = The fixed #GstCaps to suggest
  */
  void suggest(uint probability, gid.gst1.caps.Caps caps) nothrow
  {
    gst_type_find_suggest(cast(GstTypeFind*)this._cPtr, probability, caps ? cast(GstCaps*)caps._cPtr(No.Dup) : null);
  }

  /**
      If a #GstTypeFindFunction calls this function it suggests caps of the
      given media_type with the given probability.
      
      This function is similar to [gid.gst1.type_find.TypeFind.suggestSimple], but uses
      a #GstCaps with no fields.
  
      Params:
        probability = The probability in percent that the suggestion is right
        mediaType = the media type of the suggested caps
  */
  void suggestEmptySimple(uint probability, string mediaType) nothrow
  {
    const(char)* _mediaType = mediaType.toCString!(No.Malloc, No.Nullable);
    gst_type_find_suggest_empty_simple(cast(GstTypeFind*)this._cPtr, probability, _mediaType);
  }

  /**
      Registers a new typefind function to be used for typefinding. After
      registering this function will be available for typefinding.
      This function is typically called during an element's plugin initialization.
  
      Params:
        plugin = A #GstPlugin, or null for a static typefind function
        name = The name for registering
        rank = The rank (or importance) of this typefind function
        func = The #GstTypeFindFunction to use
        extensions = Optional comma-separated list of extensions
              that could belong to this type
        possibleCaps = Optionally the caps that could be returned when typefinding
                          succeeds
      Returns: true on success, false otherwise
  */
  static bool register(gid.gst1.plugin.Plugin plugin, string name, uint rank, gid.gst1.types.TypeFindFunction func, string extensions = null, gid.gst1.caps.Caps possibleCaps = null) nothrow
  {
    extern(C) void _funcCallback(GstTypeFind* find, void* userData) nothrow
    {
      gidAttachThread();
      auto _dlg = cast(gid.gst1.types.TypeFindFunction*)userData;
      auto _find = find ? new gid.gst1.type_find.TypeFind(cast(void*)find, Yes.Take)._cBorrow : null;

      try
      {
        (*_dlg)(_find);
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid.gst1.types.TypeFindFunction");
      }
      if (_find)
        _find._cUnborrow;

    }
    auto _funcCB = func ? &_funcCallback : null;
    bool _retval;
    const(char)* _name = name.toCString!(No.Malloc, No.Nullable);
    const(char)* _extensions = extensions.toCString!(No.Malloc, Yes.Nullable);
    auto _func = func ? freezeDelegate(cast(void*)&func) : null;
    GDestroyNotify _funcDestroyCB = func ? &thawDelegate : null;
    _retval = cast(bool)gst_type_find_register(plugin ? cast(GstPlugin*)plugin._cPtr(No.Dup) : null, _name, rank, _funcCB, _extensions, possibleCaps ? cast(GstCaps*)possibleCaps._cPtr(No.Dup) : null, _func, _funcDestroyCB);
    return _retval;
  }
}
