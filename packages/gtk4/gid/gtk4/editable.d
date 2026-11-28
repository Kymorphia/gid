/// Module for [Editable] interface
module gid.gtk4.editable;

public import gid.core.basictypes;
public import gid.gtk4.editable_iface_proxy;
import gid.core.utils;
import gid.gobject2.dclosure;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid.gobject2.param_spec;
import gid.gobject2.value;
import gid.gtk4.c.functions;
import gid.gtk4.c.types;
import gid.gtk4.types;

/**
    Interface for single-line text editing widgets.
    
    Typical examples of editable widgets are [gid.gtk4.entry.Entry] and
    [gid.gtk4.spin_button.SpinButton]. It contains functions for generically manipulating
    an editable widget, a large number of action signals used for key bindings,
    and several signals that an application can connect to modify the behavior
    of a widget.
    
    As an example of the latter usage, by connecting the following handler to
    [gid.gtk4.editable.Editable.insertText], an application can convert all entry
    into a widget into uppercase.
    
    ## Forcing entry to uppercase.
    
    ```c
    #include <ctype.h>
    
    void
    insert_text_handler (GtkEditable *editable,
                         const char  *text,
                         int          length,
                         int         *position,
                         gpointer     data)
    {
      char *result = g_utf8_strup (text, length);
    
      g_signal_handlers_block_by_func (editable,
                                   (gpointer) insert_text_handler, data);
      gtk_editable_insert_text (editable, result, length, position);
      g_signal_handlers_unblock_by_func (editable,
                                         (gpointer) insert_text_handler, data);
    
      g_signal_stop_emission_by_name (editable, "insert_text");
    
      g_free (result);
    }
    ```
    
    ## Implementing GtkEditable
    
    The most likely scenario for implementing [gid.gtk4.editable.Editable] on your own widget
    is that you will embed a [gid.gtk4.text.Text] inside a complex widget, and want to
    delegate the editable functionality to that text widget. [gid.gtk4.editable.Editable]
    provides some utility functions to make this easy.
    
    In your class_init function, call [gid.gtk4.editable.Editable.installProperties],
    passing the first available property ID:
    
    ```c
    static void
    my_class_init (MyClass *class)
    {
      ...
      g_object_class_install_properties (object_class, NUM_PROPERTIES, props);
      gtk_editable_install_properties (object_clas, NUM_PROPERTIES);
      ...
    }
    ```
    
    In your interface_init function for the [gid.gtk4.editable.Editable] interface, provide
    an implementation for the get_delegate vfunc that returns your text widget:
    
    ```c
    GtkEditable *
    get_editable_delegate (GtkEditable *editable)
    {
      return GTK_EDITABLE (MY_WIDGET (editable)->text_widget);
    }
    
    static void
    my_editable_init (GtkEditableInterface *iface)
    {
      iface->get_delegate = get_editable_delegate;
    }
    ```
    
    You don't need to provide any other vfuncs. The default implementations
    work by forwarding to the delegate that the GtkEditableInterface.get_delegate()
    vfunc returns.
    
    In your instance_init function, create your text widget, and then call
    [gid.gtk4.editable.Editable.initDelegate]:
    
    ```c
    static void
    my_widget_init (MyWidget *self)
    {
      ...
      self->text_widget = gtk_text_new ();
      gtk_editable_init_delegate (GTK_EDITABLE (self));
      ...
    }
    ```
    
    In your dispose function, call [gid.gtk4.editable.Editable.finishDelegate] before
    destroying your text widget:
    
    ```c
    static void
    my_widget_dispose (GObject *object)
    {
      ...
      gtk_editable_finish_delegate (GTK_EDITABLE (self));
      g_clear_pointer (&self->text_widget, gtk_widget_unparent);
      ...
    }
    ```
    
    Finally, use [gid.gtk4.editable.Editable.delegateSetProperty] in your `set_property`
    function (and similar for `get_property`), to set the editable properties:
    
    ```c
      ...
      if (gtk_editable_delegate_set_property (object, prop_id, value, pspec))
        return;
    
      switch (prop_id)
      ...
    ```
    
    It is important to note that if you create a [gid.gtk4.editable.Editable] that uses
    a delegate, the low level [gid.gtk4.editable.Editable.insertText] and
    [gid.gtk4.editable.Editable.deleteText] signals will be propagated from the
    "wrapper" editable to the delegate, but they will not be propagated from
    the delegate to the "wrapper" editable, as they would cause an infinite
    recursion. If you wish to connect to the [gid.gtk4.editable.Editable.insertText]
    and [gid.gtk4.editable.Editable.deleteText] signals, you will need to connect
    to them on the delegate obtained via [gid.gtk4.editable.Editable.getDelegate].
*/
@gidGir("Editable", "EditableInterface")
interface Editable : GidWrap
{

  /** */
  static GType _getGType() nothrow
  {
    import gid.core.loader : gidSymbolNotFound;
    return cast(void function())gtk_editable_get_type != &gidSymbolNotFound ? gtk_editable_get_type() : cast(GType)0;
  }

  /**
      Get `cursorPosition` property.
      Returns: The current position of the insertion cursor in chars.
  */
  @property int cursorPosition() nothrow;

  /**
      Get `editable` property.
      Returns: Whether the entry contents can be edited.
  */
  @property bool editable() nothrow;

  /**
      Set `editable` property.
      Params:
        propval = Whether the entry contents can be edited.
  */
  @property void editable(bool propval) nothrow;

  /**
      Get `enableUndo` property.
      Returns: If undo/redo should be enabled for the editable.
  */
  @property bool enableUndo() nothrow;

  /**
      Set `enableUndo` property.
      Params:
        propval = If undo/redo should be enabled for the editable.
  */
  @property void enableUndo(bool propval) nothrow;

  /**
      Get `maxWidthChars` property.
      Returns: The desired maximum width of the entry, in characters.
  */
  @property int maxWidthChars() nothrow;

  /**
      Set `maxWidthChars` property.
      Params:
        propval = The desired maximum width of the entry, in characters.
  */
  @property void maxWidthChars(int propval) nothrow;

  /**
      Get `selectionBound` property.
      Returns: The position of the opposite end of the selection from the cursor in chars.
  */
  @property int selectionBound() nothrow;

  /**
      Get `text` property.
      Returns: The contents of the entry.
  */
  @property string text() nothrow;

  /**
      Set `text` property.
      Params:
        propval = The contents of the entry.
  */
  @property void text(string propval) nothrow;

  /**
      Get `widthChars` property.
      Returns: Number of characters to leave space for in the entry.
  */
  @property int widthChars() nothrow;

  /**
      Set `widthChars` property.
      Params:
        propval = Number of characters to leave space for in the entry.
  */
  @property void widthChars(int propval) nothrow;

  /**
      Get `xalign` property.
      Returns: The horizontal alignment, from 0 (left) to 1 (right).
        
        Reversed for RTL layouts.
  */
  @property float xalign() nothrow;

  /**
      Set `xalign` property.
      Params:
        propval = The horizontal alignment, from 0 (left) to 1 (right).
          
          Reversed for RTL layouts.
  */
  @property void xalign(float propval) nothrow;

  /// GObject properties of this interface (used by DigSubclass)
  alias _gidIfaceProperties = imported!"std.meta".AliasSeq!(
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("cursor-position", "cursorPosition", int, true, false, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("editable", "editable", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("enable-undo", "enableUndo", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("max-width-chars", "maxWidthChars", int, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("selection-bound", "selectionBound", int, true, false, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("text", "text", string, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("width-chars", "widthChars", int, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("xalign", "xalign", float, true, true, false)
  );

  /**
      Gets a property of the [gid.gtk4.editable.Editable] delegate for object.
      
      This is helper function that should be called in the `get_property`
      function of your [gid.gtk4.editable.Editable] implementation, before handling your
      own properties.
  
      Params:
        object = a [gid.gobject2.object.ObjectWrap]
        propId = a property ID
        value = value to set
        pspec = the [gid.gobject2.param_spec.ParamSpec] for the property
      Returns: true if the property was found
  */
  static bool delegateGetProperty(gid.gobject2.object.ObjectWrap object, uint propId, gid.gobject2.value.Value value, gid.gobject2.param_spec.ParamSpec pspec) nothrow
  {
    bool _retval;
    _retval = cast(bool)gtk_editable_delegate_get_property(object ? cast(GObject*)object._cPtr(No.Dup) : null, propId, value ? cast(GValue*)value._cPtr(No.Dup) : null, pspec ? cast(GParamSpec*)pspec._cPtr(No.Dup) : null);
    return _retval;
  }

  /**
      Sets a property on the [gid.gtk4.editable.Editable] delegate for object.
      
      This is a helper function that should be called in the `set_property`
      function of your [gid.gtk4.editable.Editable] implementation, before handling your
      own properties.
  
      Params:
        object = a [gid.gobject2.object.ObjectWrap]
        propId = a property ID
        value = value to set
        pspec = the [gid.gobject2.param_spec.ParamSpec] for the property
      Returns: true if the property was found
  */
  static bool delegateSetProperty(gid.gobject2.object.ObjectWrap object, uint propId, gid.gobject2.value.Value value, gid.gobject2.param_spec.ParamSpec pspec) nothrow
  {
    bool _retval;
    _retval = cast(bool)gtk_editable_delegate_set_property(object ? cast(GObject*)object._cPtr(No.Dup) : null, propId, value ? cast(const(GValue)*)value._cPtr(No.Dup) : null, pspec ? cast(GParamSpec*)pspec._cPtr(No.Dup) : null);
    return _retval;
  }










  /**
      Retrieves the accessible platform state from the editable delegate.
      
      This is an helper function to retrieve the accessible state for
      [gid.gtk4.editable.Editable] interface implementations using a delegate pattern.
      
      You should call this function in your editable widget implementation
      of the `vfuncGtk.Accessible.get_platform_state` virtual function, for
      instance:
      
      ```c
      static void
      accessible_interface_init (GtkAccessibleInterface *iface)
      {
        iface->get_platform_state = your_editable_get_accessible_platform_state;
      }
      
      static gboolean
      your_editable_get_accessible_platform_state (GtkAccessible *accessible,
                                                   GtkAccessiblePlatformState state)
      {
        return gtk_editable_delegate_get_accessible_platform_state (GTK_EDITABLE (accessible), state);
      }
      ```
      
      Note that the widget which is the delegate *must* be a direct child of
      this widget, otherwise your implementation of `vfuncGtk.Accessible.get_platform_state`
      might not even be called, as the platform change will originate from
      the parent of the delegate, and, as a result, will not work properly.
      
      So, if you can't ensure the direct child condition, you should give the
      delegate the [gid.gtk4.types.AccessibleRole.TextBox] role, or you can
      change your tree to allow this function to work.
  
      Params:
        state = what kind of accessible state to retrieve
      Returns: the accessible platform state of the delegate
  */
  bool delegateGetAccessiblePlatformState(gid.gtk4.types.AccessiblePlatformState state);

  /**
      Deletes the currently selected text of the editable.
      
      This call doesn’t do anything if there is no selected text.
  */
  void deleteSelection();

  /**
      Deletes a sequence of characters.
      
      The characters that are deleted are those characters at positions
      from start_pos up to, but not including end_pos. If end_pos is
      negative, then the characters deleted are those from start_pos to
      the end of the text.
      
      Note that the positions are specified in characters, not bytes.
  
      Params:
        startPos = start position
        endPos = end position
  */
  void deleteText(int startPos, int endPos);

  /**
      Undoes the setup done by [gid.gtk4.editable.Editable.initDelegate].
      
      This is a helper function that should be called from dispose,
      before removing the delegate object.
  */
  void finishDelegate();

  /**
      Gets the alignment of the editable.
      Returns: the alignment
  */
  float getAlignment();

  /**
      Retrieves a sequence of characters.
      
      The characters that are retrieved are those characters at positions
      from start_pos up to, but not including end_pos. If end_pos is negative,
      then the characters retrieved are those characters from start_pos to
      the end of the text.
      
      Note that positions are specified in characters, not bytes.
  
      Params:
        startPos = start of text
        endPos = end of text
      Returns: a pointer to the contents of the widget as a
          string. This string is allocated by the [gid.gtk4.editable.Editable] implementation
          and should be freed by the caller.
  */
  string getChars(int startPos, int endPos);

  /**
      Gets the [gid.gtk4.editable.Editable] that editable is delegating its
      implementation to.
      
      Typically, the delegate is a [gid.gtk4.text.Text] widget.
      Returns: the delegate [gid.gtk4.editable.Editable]
  */
  gid.gtk4.editable.Editable getDelegate();

  /**
      Retrieves whether editable is editable.
      Returns: true if editable is editable.
  */
  bool getEditable();

  /**
      Gets if undo/redo actions are enabled for editable
      Returns: true if undo is enabled
  */
  bool getEnableUndo();

  /**
      Retrieves the desired maximum width of editable, in characters.
      Returns: the maximum width of the entry, in characters
  */
  int getMaxWidthChars();

  /**
      Retrieves the current position of the cursor relative
      to the start of the content of the editable.
      
      Note that this position is in characters, not in bytes.
      Returns: the cursor position
  */
  int getPosition();

  /**
      Retrieves the selection bound of the editable.
      
      start_pos will be filled with the start of the selection and
      end_pos with end. If no text was selected both will be identical
      and false will be returned.
      
      Note that positions are specified in characters, not bytes.
  
      Params:
        startPos = location to store the starting position
        endPos = location to store the end position
      Returns: true if there is a non-empty selection, false otherwise
  */
  bool getSelectionBounds(out int startPos, out int endPos);

  /**
      Retrieves the contents of editable.
      
      The returned string is owned by GTK and must not be modified or freed.
      Returns: a pointer to the contents of the editable
  */
  string getText();

  /**
      Gets the number of characters of space reserved
      for the contents of the editable.
      Returns: number of chars to request space for, or negative if unset
  */
  int getWidthChars();

  /**
      Sets up a delegate for [gid.gtk4.editable.Editable].
      
      This is assuming that the get_delegate vfunc in the [gid.gtk4.editable.Editable]
      interface has been set up for the editable's type.
      
      This is a helper function that should be called in instance init,
      after creating the delegate object.
  */
  void initDelegate();

  /**
      Inserts length bytes of text into the contents of the
      widget, at position position.
      
      Note that the position is in characters, not in bytes.
      The function updates position to point after the newly
      inserted text.
  
      Params:
        text = the text to insert
        position = location of the position text will be inserted at
  */
  void insertText(string text, ref int position);

  /**
      Selects a region of text.
      
      The characters that are selected are those characters at positions
      from start_pos up to, but not including end_pos. If end_pos is
      negative, then the characters selected are those characters from
      start_pos to  the end of the text.
      
      Note that positions are specified in characters, not bytes.
  
      Params:
        startPos = start of region
        endPos = end of region
  */
  void selectRegion(int startPos, int endPos);

  /**
      Sets the alignment for the contents of the editable.
      
      This controls the horizontal positioning of the contents when
      the displayed text is shorter than the width of the editable.
  
      Params:
        xalign = The horizontal alignment, from 0 (left) to 1 (right).
            Reversed for RTL layouts
  */
  void setAlignment(float xalign);

  /**
      Determines if the user can edit the text in the editable widget.
  
      Params:
        isEditable = true if the user is allowed to edit the text
            in the widget
  */
  void setEditable(bool isEditable);

  /**
      If enabled, changes to editable will be saved for undo/redo
      actions.
      
      This results in an additional copy of text changes and are not
      stored in secure memory. As such, undo is forcefully disabled
      when [gid.gtk4.text.Text.visibility] is set to false.
  
      Params:
        enableUndo = if undo/redo should be enabled
  */
  void setEnableUndo(bool enableUndo);

  /**
      Sets the desired maximum width in characters of editable.
  
      Params:
        nChars = the new desired maximum width, in characters
  */
  void setMaxWidthChars(int nChars);

  /**
      Sets the cursor position in the editable to the given value.
      
      The cursor is displayed before the character with the given (base 0)
      index in the contents of the editable. The value must be less than
      or equal to the number of characters in the editable. A value of -1
      indicates that the position should be set after the last character
      of the editable. Note that position is in characters, not in bytes.
  
      Params:
        position = the position of the cursor
  */
  void setPosition(int position);

  /**
      Sets the text in the editable to the given value.
      
      This is replacing the current contents.
  
      Params:
        text = the text to set
  */
  void setText(string text);

  /**
      Changes the size request of the editable to be about the
      right size for n_chars characters.
      
      Note that it changes the size request, the size can still
      be affected by how you pack the widget into containers.
      If n_chars is -1, the size reverts to the default size.
  
      Params:
        nChars = width in chars
  */
  void setWidthChars(int nChars);

  /**
      Connect to `Changed` signal.
  
      Emitted at the end of a single user-visible operation on the
        contents.
        
        E.g., a paste operation that replaces the contents of the
        selection will cause only one signal emission (even though it
        is implemented by first deleting the selection, then inserting
        the new content, and may cause multiple ::notify::text signals
        to be emitted).
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(gid.gtk4.editable.Editable editable)`
  
          `editable` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectChanged(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] : gid.gtk4.editable.Editable)))
  && Parameters!T.length < 2)
  {
    extern(C) void _cmarshal(GClosure* _closure, GValue* _returnValue, uint _nParams, const(GValue)* _paramVals, void* _invocHint, void* _marshalData) nothrow
    {
      gidAttachThread();
      assert(_nParams == 1, "Unexpected number of signal parameters");
      auto _dClosure = cast(DGClosure!T*)_closure;
      Tuple!(Parameters!T) _paramTuple;

      static if (Parameters!T.length > 0)
        _paramTuple[0] = getVal!(Parameters!T[0])(&_paramVals[0]);

      try
      {
        _dClosure.cb(_paramTuple[]);
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.changed");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("changed", closure, after);
  }

  /**
      Connect to `DeleteText` signal.
  
      Emitted when text is deleted from the widget by the user.
        
        The default handler for this signal will normally be responsible for
        deleting the text, so by connecting to this signal and then stopping
        the signal with [gid.gobject2.global.signalStopEmission], it is possible to modify the
        range of deleted text, or prevent it from being deleted entirely.
        
        The start_pos and end_pos parameters are interpreted as for
        [gid.gtk4.editable.Editable.deleteText].
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(int startPos, int endPos, gid.gtk4.editable.Editable editable)`
  
          `startPos` the starting position (optional)
  
          `endPos` the end position (optional)
  
          `editable` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectDeleteText(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] == int)))
  && (Parameters!T.length < 2 || (ParameterStorageClassTuple!T[1] == ParameterStorageClass.none && is(Parameters!T[1] == int)))
  && (Parameters!T.length < 3 || (ParameterStorageClassTuple!T[2] == ParameterStorageClass.none && is(Parameters!T[2] : gid.gtk4.editable.Editable)))
  && Parameters!T.length < 4)
  {
    extern(C) void _cmarshal(GClosure* _closure, GValue* _returnValue, uint _nParams, const(GValue)* _paramVals, void* _invocHint, void* _marshalData) nothrow
    {
      gidAttachThread();
      assert(_nParams == 3, "Unexpected number of signal parameters");
      auto _dClosure = cast(DGClosure!T*)_closure;
      Tuple!(Parameters!T) _paramTuple;

      static if (Parameters!T.length > 0)
        _paramTuple[0] = getVal!(Parameters!T[0])(&_paramVals[1]);

      static if (Parameters!T.length > 1)
        _paramTuple[1] = getVal!(Parameters!T[1])(&_paramVals[2]);

      static if (Parameters!T.length > 2)
        _paramTuple[2] = getVal!(Parameters!T[2])(&_paramVals[0]);

      try
      {
        _dClosure.cb(_paramTuple[]);
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.deleteText");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("delete-text", closure, after);
  }

  /**
      Connect to `InsertText` signal.
  
      Emitted when text is inserted into the widget by the user.
        
        The default handler for this signal will normally be responsible
        for inserting the text, so by connecting to this signal and then
        stopping the signal with [gid.gobject2.global.signalStopEmission], it is possible
        to modify the inserted text, or prevent it from being inserted entirely.
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(string text, ref int position, gid.gtk4.editable.Editable editable)`
  
          `text` the new text to insert (optional)
  
          `position` the position, in characters,
                at which to insert the new text. this is an in-out
                parameter.  After the signal emission is finished, it
                should point after the newly inserted text. (optional)
  
          `editable` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectInsertText(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] == string)))
  && (Parameters!T.length < 2 || (ParameterStorageClassTuple!T[1] == ParameterStorageClass.ref_ && is(Parameters!T[1] == int)))
  && (Parameters!T.length < 3 || (ParameterStorageClassTuple!T[2] == ParameterStorageClass.none && is(Parameters!T[2] : gid.gtk4.editable.Editable)))
  && Parameters!T.length < 4)
  {
    extern(C) void _cmarshal(GClosure* _closure, GValue* _returnValue, uint _nParams, const(GValue)* _paramVals, void* _invocHint, void* _marshalData) nothrow
    {
      gidAttachThread();
      assert(_nParams == 4, "Unexpected number of signal parameters");
      auto _dClosure = cast(DGClosure!T*)_closure;
      Tuple!(Parameters!T) _paramTuple;
      auto length = getVal!(int)(&_paramVals[2]);

      static if (Parameters!T.length > 1)
      {
        if (auto _p = getVal!(Parameters!T[1]*)(&_paramVals[3]))
          _paramTuple[1] = *_p;
      }

      static if (Parameters!T.length > 2)
        _paramTuple[2] = getVal!(Parameters!T[2])(&_paramVals[0]);

      static if (Parameters!T.length > 0)
        _paramTuple[0] = getStringWithLength(&_paramVals[1], length);

      try
      {
        _dClosure.cb(_paramTuple[]);
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.insertText");
      }

      static if (Parameters!T.length > 1)
      {
        if (auto _p = getVal!(Parameters!T[1]*)(&_paramVals[3]))
          *_p = _paramTuple[1];
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("insert-text", closure, after);
  }
}

/// Fluent builder implementation template for [gid.gtk4.editable.Editable]
interface EditableGidBuilderImpl(T)
{

  /**
      Set `editable` property.
      Params:
        propval = Whether the entry contents can be edited.
      Returns: Builder instance for fluent chaining
  */
  T editable(bool propval) nothrow;

  /**
      Set `enableUndo` property.
      Params:
        propval = If undo/redo should be enabled for the editable.
      Returns: Builder instance for fluent chaining
  */
  T enableUndo(bool propval) nothrow;

  /**
      Set `maxWidthChars` property.
      Params:
        propval = The desired maximum width of the entry, in characters.
      Returns: Builder instance for fluent chaining
  */
  T maxWidthChars(int propval) nothrow;

  /**
      Set `text` property.
      Params:
        propval = The contents of the entry.
      Returns: Builder instance for fluent chaining
  */
  T text(string propval) nothrow;

  /**
      Set `widthChars` property.
      Params:
        propval = Number of characters to leave space for in the entry.
      Returns: Builder instance for fluent chaining
  */
  T widthChars(int propval) nothrow;

  /**
      Set `xalign` property.
      Params:
        propval = The horizontal alignment, from 0 (left) to 1 (right).
          
          Reversed for RTL layouts.
      Returns: Builder instance for fluent chaining
  */
  T xalign(float propval) nothrow;
}
