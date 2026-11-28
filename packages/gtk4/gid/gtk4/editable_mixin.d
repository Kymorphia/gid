/// Module for [Editable] interface mixin
module gid.gtk4.editable_mixin;

public import gid.core.basictypes;
public import gid.gtk4.editable;
public import gid.gtk4.editable_iface_proxy;
public import gid.core.utils;
public import gid.gobject2.c.functions;
public import gid.gobject2.c.types;
public import gid.gobject2.dclosure;
public import gid.gobject2.gid_builder;
public import gid.gobject2.object;
public import gid.gobject2.param_spec;
public import gid.gobject2.value;
public import gid.gtk4.c.functions;
public import gid.gtk4.c.types;
public import gid.gtk4.types;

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
template EditableT()
{
  static import gid.core.basictypes;
  static import gid.gtk4.editable;
  static import gid.gtk4.editable_iface_proxy;
  static import gid.gobject2.object;
  static import gid.core.utils;
  static import gid.gobject2.c.functions;
  static import gid.gobject2.c.types;
  static import gid.gobject2.dclosure;
  static import gid.gobject2.gid_builder;
  static import gid.gobject2.param_spec;
  static import gid.gobject2.value;
  static import gid.gtk4.c.functions;
  static import gid.gtk4.c.types;
  static import gid.gtk4.types;

  /**
      Get `cursorPosition` property.
      Returns: The current position of the insertion cursor in chars.
  */
  @(gid.gobject2.object._gidGenerated) @property int cursorPosition() nothrow
  {
    return getPosition();
  }

  /**
      Get `editable` property.
      Returns: Whether the entry contents can be edited.
  */
  @(gid.gobject2.object._gidGenerated) @property bool editable() nothrow
  {
    return getEditable();
  }

  /**
      Set `editable` property.
      Params:
        propval = Whether the entry contents can be edited.
  */
  @(gid.gobject2.object._gidGenerated) @property void editable(bool propval) nothrow
  {
    setEditable(propval);
  }

  /**
      Get `enableUndo` property.
      Returns: If undo/redo should be enabled for the editable.
  */
  @(gid.gobject2.object._gidGenerated) @property bool enableUndo() nothrow
  {
    return getEnableUndo();
  }

  /**
      Set `enableUndo` property.
      Params:
        propval = If undo/redo should be enabled for the editable.
  */
  @(gid.gobject2.object._gidGenerated) @property void enableUndo(bool propval) nothrow
  {
    setEnableUndo(propval);
  }

  /**
      Get `maxWidthChars` property.
      Returns: The desired maximum width of the entry, in characters.
  */
  @(gid.gobject2.object._gidGenerated) @property int maxWidthChars() nothrow
  {
    return getMaxWidthChars();
  }

  /**
      Set `maxWidthChars` property.
      Params:
        propval = The desired maximum width of the entry, in characters.
  */
  @(gid.gobject2.object._gidGenerated) @property void maxWidthChars(int propval) nothrow
  {
    setMaxWidthChars(propval);
  }

  /**
      Get `selectionBound` property.
      Returns: The position of the opposite end of the selection from the cursor in chars.
  */
  @(gid.gobject2.object._gidGenerated) @property int selectionBound() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(int)("selection-bound");
  }

  /**
      Get `text` property.
      Returns: The contents of the entry.
  */
  @(gid.gobject2.object._gidGenerated) @property string text() nothrow
  {
    return getText();
  }

  /**
      Set `text` property.
      Params:
        propval = The contents of the entry.
  */
  @(gid.gobject2.object._gidGenerated) @property void text(string propval) nothrow
  {
    setText(propval);
  }

  /**
      Get `widthChars` property.
      Returns: Number of characters to leave space for in the entry.
  */
  @(gid.gobject2.object._gidGenerated) @property int widthChars() nothrow
  {
    return getWidthChars();
  }

  /**
      Set `widthChars` property.
      Params:
        propval = Number of characters to leave space for in the entry.
  */
  @(gid.gobject2.object._gidGenerated) @property void widthChars(int propval) nothrow
  {
    setWidthChars(propval);
  }

  /**
      Get `xalign` property.
      Returns: The horizontal alignment, from 0 (left) to 1 (right).
        
        Reversed for RTL layouts.
  */
  @(gid.gobject2.object._gidGenerated) @property float xalign() nothrow
  {
    return getAlignment();
  }

  /**
      Set `xalign` property.
      Params:
        propval = The horizontal alignment, from 0 (left) to 1 (right).
          
          Reversed for RTL layouts.
  */
  @(gid.gobject2.object._gidGenerated) @property void xalign(float propval) nothrow
  {
    setAlignment(propval);
  }



  /** */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncChanged()
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.changed)
      return;

    _klass.changed(cast(GtkEditable*)this._cPtr);
  }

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
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncDeleteText`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncDeleteText(int startPos, int endPos)
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.deleteText)
      return;

    _klass.deleteText(cast(GtkEditable*)this._cPtr, startPos, endPos);
  }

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
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncDoDeleteText`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncDoDeleteText(int startPos, int endPos)
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.doDeleteText)
      return;

    _klass.doDeleteText(cast(GtkEditable*)this._cPtr, startPos, endPos);
  }

  /**
      Inserts length bytes of text into the contents of the
      widget, at position position.
      
      Note that the position is in characters, not in bytes.
      The function updates position to point after the newly
      inserted text.
  
      Params:
        text = the text to insert
        length = the length of the text in bytes, or -1
        position = location of the position text will be inserted at
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncDoInsertText`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncDoInsertText(string text, int length, ref int position)
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.doInsertText)
      return;

    const(char)* _text = text.toCString!(No.Malloc, No.Nullable);
    _klass.doInsertText(cast(GtkEditable*)this._cPtr, _text, length, cast(int*)&position);
  }

  /**
      Gets the [gid.gtk4.editable.Editable] that editable is delegating its
      implementation to.
      
      Typically, the delegate is a [gid.gtk4.text.Text] widget.
      Returns: the delegate [gid.gtk4.editable.Editable]
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncGetDelegate`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected gid.gtk4.editable.Editable vfuncGetDelegate()
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.getDelegate)
      return typeof(return).init;

    GtkEditable* _cretval;
    _cretval = _klass.getDelegate(cast(GtkEditable*)this._cPtr);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid.gtk4.editable.Editable)(cast(GtkEditable*)_cretval, No.Take);
    return _retval;
  }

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
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncGetSelectionBounds`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected bool vfuncGetSelectionBounds(out int startPos, out int endPos)
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.getSelectionBounds)
      return typeof(return).init;

    bool _retval;
    _retval = cast(bool)_klass.getSelectionBounds(cast(GtkEditable*)this._cPtr, cast(int*)&startPos, cast(int*)&endPos);
    return _retval;
  }

  /**
      Retrieves the contents of editable.
      
      The returned string is owned by GTK and must not be modified or freed.
      Returns: a pointer to the contents of the editable
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncGetText`
      to chain up from an override.
      Overriding it from D is not supported (callback string return value with transfer none is not supported).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected string vfuncGetText()
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.getText)
      return typeof(return).init;

    const(char)* _cretval;
    _cretval = _klass.getText(cast(GtkEditable*)this._cPtr);
    string _retval = (cast(const(char)*)_cretval).fromCString!(No.Free);
    return _retval;
  }

  /**
      Inserts length bytes of text into the contents of the
      widget, at position position.
      
      Note that the position is in characters, not in bytes.
      The function updates position to point after the newly
      inserted text.
  
      Params:
        text = the text to insert
        length = the length of the text in bytes, or -1
        position = location of the position text will be inserted at
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncInsertText`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncInsertText(string text, int length, ref int position)
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.insertText)
      return;

    const(char)* _text = text.toCString!(No.Malloc, No.Nullable);
    _klass.insertText(cast(GtkEditable*)this._cPtr, _text, length, cast(int*)&position);
  }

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
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncSetSelectionBounds`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncSetSelectionBounds(int startPos, int endPos)
  {
    auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk4.editable.Editable._getGType);
    if (!_klass || !_klass.setSelectionBounds)
      return;

    _klass.setSelectionBounds(cast(GtkEditable*)this._cPtr, startPos, endPos);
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
  override bool delegateGetAccessiblePlatformState(gid.gtk4.types.AccessiblePlatformState state) nothrow
  {
    bool _retval;
    _retval = cast(bool)gtk_editable_delegate_get_accessible_platform_state(cast(GtkEditable*)this._cPtr, state);
    return _retval;
  }

  /**
      Deletes the currently selected text of the editable.
      
      This call doesn’t do anything if there is no selected text.
  */
  override void deleteSelection() nothrow
  {
    gtk_editable_delete_selection(cast(GtkEditable*)this._cPtr);
  }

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
  override void deleteText(int startPos, int endPos) nothrow
  {
    gtk_editable_delete_text(cast(GtkEditable*)this._cPtr, startPos, endPos);
  }

  /**
      Undoes the setup done by [gid.gtk4.editable.Editable.initDelegate].
      
      This is a helper function that should be called from dispose,
      before removing the delegate object.
  */
  override void finishDelegate() nothrow
  {
    gtk_editable_finish_delegate(cast(GtkEditable*)this._cPtr);
  }

  /**
      Gets the alignment of the editable.
      Returns: the alignment
  */
  override float getAlignment() nothrow
  {
    float _retval;
    _retval = gtk_editable_get_alignment(cast(GtkEditable*)this._cPtr);
    return _retval;
  }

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
  override string getChars(int startPos, int endPos) nothrow
  {
    char* _cretval;
    _cretval = gtk_editable_get_chars(cast(GtkEditable*)this._cPtr, startPos, endPos);
    string _retval = (cast(const(char)*)_cretval).fromCString!(Yes.Free);
    return _retval;
  }

  /**
      Gets the [gid.gtk4.editable.Editable] that editable is delegating its
      implementation to.
      
      Typically, the delegate is a [gid.gtk4.text.Text] widget.
      Returns: the delegate [gid.gtk4.editable.Editable]
  */
  override gid.gtk4.editable.Editable getDelegate() nothrow
  {
    GtkEditable* _cretval;
    _cretval = gtk_editable_get_delegate(cast(GtkEditable*)this._cPtr);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid.gtk4.editable.Editable)(cast(GtkEditable*)_cretval, No.Take);
    return _retval;
  }

  /**
      Retrieves whether editable is editable.
      Returns: true if editable is editable.
  */
  override bool getEditable() nothrow
  {
    bool _retval;
    _retval = cast(bool)gtk_editable_get_editable(cast(GtkEditable*)this._cPtr);
    return _retval;
  }

  /**
      Gets if undo/redo actions are enabled for editable
      Returns: true if undo is enabled
  */
  override bool getEnableUndo() nothrow
  {
    bool _retval;
    _retval = cast(bool)gtk_editable_get_enable_undo(cast(GtkEditable*)this._cPtr);
    return _retval;
  }

  /**
      Retrieves the desired maximum width of editable, in characters.
      Returns: the maximum width of the entry, in characters
  */
  override int getMaxWidthChars() nothrow
  {
    int _retval;
    _retval = gtk_editable_get_max_width_chars(cast(GtkEditable*)this._cPtr);
    return _retval;
  }

  /**
      Retrieves the current position of the cursor relative
      to the start of the content of the editable.
      
      Note that this position is in characters, not in bytes.
      Returns: the cursor position
  */
  override int getPosition() nothrow
  {
    int _retval;
    _retval = gtk_editable_get_position(cast(GtkEditable*)this._cPtr);
    return _retval;
  }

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
  override bool getSelectionBounds(out int startPos, out int endPos) nothrow
  {
    bool _retval;
    _retval = cast(bool)gtk_editable_get_selection_bounds(cast(GtkEditable*)this._cPtr, cast(int*)&startPos, cast(int*)&endPos);
    return _retval;
  }

  /**
      Retrieves the contents of editable.
      
      The returned string is owned by GTK and must not be modified or freed.
      Returns: a pointer to the contents of the editable
  */
  override string getText() nothrow
  {
    const(char)* _cretval;
    _cretval = gtk_editable_get_text(cast(GtkEditable*)this._cPtr);
    string _retval = (cast(const(char)*)_cretval).fromCString!(No.Free);
    return _retval;
  }

  /**
      Gets the number of characters of space reserved
      for the contents of the editable.
      Returns: number of chars to request space for, or negative if unset
  */
  override int getWidthChars() nothrow
  {
    int _retval;
    _retval = gtk_editable_get_width_chars(cast(GtkEditable*)this._cPtr);
    return _retval;
  }

  /**
      Sets up a delegate for [gid.gtk4.editable.Editable].
      
      This is assuming that the get_delegate vfunc in the [gid.gtk4.editable.Editable]
      interface has been set up for the editable's type.
      
      This is a helper function that should be called in instance init,
      after creating the delegate object.
  */
  override void initDelegate() nothrow
  {
    gtk_editable_init_delegate(cast(GtkEditable*)this._cPtr);
  }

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
  override void insertText(string text, ref int position) nothrow
  {
    int _length;
    if (text)
      _length = cast(int)text.length;

    auto _text = cast(char*)text.ptr;
    gtk_editable_insert_text(cast(GtkEditable*)this._cPtr, _text, _length, cast(int*)&position);
  }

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
  override void selectRegion(int startPos, int endPos) nothrow
  {
    gtk_editable_select_region(cast(GtkEditable*)this._cPtr, startPos, endPos);
  }

  /**
      Sets the alignment for the contents of the editable.
      
      This controls the horizontal positioning of the contents when
      the displayed text is shorter than the width of the editable.
  
      Params:
        xalign = The horizontal alignment, from 0 (left) to 1 (right).
            Reversed for RTL layouts
  */
  override void setAlignment(float xalign) nothrow
  {
    gtk_editable_set_alignment(cast(GtkEditable*)this._cPtr, xalign);
  }

  /**
      Determines if the user can edit the text in the editable widget.
  
      Params:
        isEditable = true if the user is allowed to edit the text
            in the widget
  */
  override void setEditable(bool isEditable) nothrow
  {
    gtk_editable_set_editable(cast(GtkEditable*)this._cPtr, isEditable);
  }

  /**
      If enabled, changes to editable will be saved for undo/redo
      actions.
      
      This results in an additional copy of text changes and are not
      stored in secure memory. As such, undo is forcefully disabled
      when [gid.gtk4.text.Text.visibility] is set to false.
  
      Params:
        enableUndo = if undo/redo should be enabled
  */
  override void setEnableUndo(bool enableUndo) nothrow
  {
    gtk_editable_set_enable_undo(cast(GtkEditable*)this._cPtr, enableUndo);
  }

  /**
      Sets the desired maximum width in characters of editable.
  
      Params:
        nChars = the new desired maximum width, in characters
  */
  override void setMaxWidthChars(int nChars) nothrow
  {
    gtk_editable_set_max_width_chars(cast(GtkEditable*)this._cPtr, nChars);
  }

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
  override void setPosition(int position) nothrow
  {
    gtk_editable_set_position(cast(GtkEditable*)this._cPtr, position);
  }

  /**
      Sets the text in the editable to the given value.
      
      This is replacing the current contents.
  
      Params:
        text = the text to set
  */
  override void setText(string text) nothrow
  {
    const(char)* _text = text.toCString!(No.Malloc, No.Nullable);
    gtk_editable_set_text(cast(GtkEditable*)this._cPtr, _text);
  }

  /**
      Changes the size request of the editable to be about the
      right size for n_chars characters.
      
      Note that it changes the size request, the size can still
      be affected by how you pack the widget into containers.
      If n_chars is -1, the size reverts to the default size.
  
      Params:
        nChars = width in chars
  */
  override void setWidthChars(int nChars) nothrow
  {
    gtk_editable_set_width_chars(cast(GtkEditable*)this._cPtr, nChars);
  }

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
    return connectSignalClosure("changed", closure, after);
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
    return connectSignalClosure("delete-text", closure, after);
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
    return connectSignalClosure("insert-text", closure, after);
  }

  /// True if the D class T overrides any vfunc method of gid.gtk4.editable.Editable (DiG)
  enum bool _ifaceVfuncsOverridden_gid_gtk4_editable_Editable(T) = !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncChanged", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncDeleteText", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncDoDeleteText", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncDoInsertText", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncGetDelegate", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncGetSelectionBounds", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncGetText", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncInsertText", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncSetSelectionBounds", true)[0], gid.gobject2.object._gidIfaceVfunc);

  /**
      Install the C trampolines of the gid.gtk4.editable.Editable vfunc methods which a D class overrides into the interface
      structure of its GType (DiG, see gid.gobject2.object.DigSubclass). Overriding a vfunc method which has no
      trampoline is a compile error.
      Params:
        T = D class
        iface = Interface structure of the GType registered for T
  */
  static void _installIfaceVfuncs_gid_gtk4_editable_Editable(T)(void* iface) nothrow
  {
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncChanged", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk4_editable_Editable(iface, "changed");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncDeleteText", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk4_editable_Editable(iface, "delete_text");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncDoDeleteText", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk4_editable_Editable(iface, "do_delete_text");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncDoInsertText", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk4_editable_Editable(iface, "do_insert_text");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncGetDelegate", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk4_editable_Editable(iface, "get_delegate");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncGetSelectionBounds", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk4_editable_Editable(iface, "get_selection_bounds");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncGetText", true)[0], gid.gobject2.object._gidIfaceVfunc))
      static assert(0, "Overriding gid.gtk4.editable.Editable.vfuncGetText is not supported: callback string return value with transfer none is not supported");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncInsertText", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk4_editable_Editable(iface, "insert_text");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncSetSelectionBounds", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk4_editable_Editable(iface, "set_selection_bounds");
  }

  private static void _installIfaceVfunc_gid_gtk4_editable_Editable(void* iface, string vfunc) nothrow
  {
    auto _klass = cast(GtkEditableInterface*)iface;

    switch (vfunc)
    {
      case "changed":
      {
        static extern(C) void _vfuncChangedTramp(GtkEditable* editable) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)editable);
          if (!_obj)
          {
            auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)editable), gid.gtk4.editable.Editable._getGType);
            if (_klass && _klass.changed)
              return (cast(typeof(&_vfuncChangedTramp))_klass.changed)(editable);
            return;
          }

          try
          {
            _obj.vfuncChanged();
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.vfuncChanged");
          }
        }

        _klass.changed = cast(typeof(_klass.changed))&_vfuncChangedTramp;
        break;
      }
      case "delete_text":
      {
        static extern(C) void _vfuncDeleteTextTramp(GtkEditable* editable, int startPos, int endPos) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)editable);
          if (!_obj)
          {
            auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)editable), gid.gtk4.editable.Editable._getGType);
            if (_klass && _klass.deleteText)
              return (cast(typeof(&_vfuncDeleteTextTramp))_klass.deleteText)(editable, startPos, endPos);
            return;
          }

          try
          {
            _obj.vfuncDeleteText(startPos, endPos);
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.vfuncDeleteText");
          }
        }

        _klass.deleteText = cast(typeof(_klass.deleteText))&_vfuncDeleteTextTramp;
        break;
      }
      case "do_delete_text":
      {
        static extern(C) void _vfuncDoDeleteTextTramp(GtkEditable* editable, int startPos, int endPos) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)editable);
          if (!_obj)
          {
            auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)editable), gid.gtk4.editable.Editable._getGType);
            if (_klass && _klass.doDeleteText)
              return (cast(typeof(&_vfuncDoDeleteTextTramp))_klass.doDeleteText)(editable, startPos, endPos);
            return;
          }

          try
          {
            _obj.vfuncDoDeleteText(startPos, endPos);
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.vfuncDoDeleteText");
          }
        }

        _klass.doDeleteText = cast(typeof(_klass.doDeleteText))&_vfuncDoDeleteTextTramp;
        break;
      }
      case "do_insert_text":
      {
        static extern(C) void _vfuncDoInsertTextTramp(GtkEditable* editable, const(char)* text, int length, int* position) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)editable);
          if (!_obj)
          {
            auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)editable), gid.gtk4.editable.Editable._getGType);
            if (_klass && _klass.doInsertText)
              return (cast(typeof(&_vfuncDoInsertTextTramp))_klass.doInsertText)(editable, text, length, position);
            return;
          }

          string _text = text.fromCString!(No.Free);

          try
          {
            _obj.vfuncDoInsertText(_text, length, *position);
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.vfuncDoInsertText");
          }
        }

        _klass.doInsertText = cast(typeof(_klass.doInsertText))&_vfuncDoInsertTextTramp;
        break;
      }
      case "get_delegate":
      {
        static extern(C) GtkEditable* _vfuncGetDelegateTramp(GtkEditable* editable) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)editable);
          if (!_obj)
          {
            auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)editable), gid.gtk4.editable.Editable._getGType);
            if (_klass && _klass.getDelegate)
              return (cast(typeof(&_vfuncGetDelegateTramp))_klass.getDelegate)(editable);
            return typeof(return).init;
          }

          gid.gtk4.editable.Editable _dretval;

          try
          {
            _dretval = _obj.vfuncGetDelegate();
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.vfuncGetDelegate");
          }
          auto _retval = _dretval ? cast(GtkEditable*)(cast(gid.gobject2.object.ObjectWrap)_dretval)._cPtr(No.Dup) : null;

          return _retval;
        }

        _klass.getDelegate = cast(typeof(_klass.getDelegate))&_vfuncGetDelegateTramp;
        break;
      }
      case "get_selection_bounds":
      {
        static extern(C) gboolean _vfuncGetSelectionBoundsTramp(GtkEditable* editable, int* startPos, int* endPos) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)editable);
          if (!_obj)
          {
            auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)editable), gid.gtk4.editable.Editable._getGType);
            if (_klass && _klass.getSelectionBounds)
              return (cast(typeof(&_vfuncGetSelectionBoundsTramp))_klass.getSelectionBounds)(editable, startPos, endPos);
            return typeof(return).init;
          }

          typeof(*startPos) _startPosNull;
          if (!startPos)
            startPos = &_startPosNull;

          typeof(*endPos) _endPosNull;
          if (!endPos)
            endPos = &_endPosNull;

          bool _dretval;

          try
          {
            _dretval = _obj.vfuncGetSelectionBounds(*startPos, *endPos);
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.vfuncGetSelectionBounds");
          }
          auto _retval = cast(gboolean)_dretval;

          return _retval;
        }

        _klass.getSelectionBounds = cast(typeof(_klass.getSelectionBounds))&_vfuncGetSelectionBoundsTramp;
        break;
      }
      case "insert_text":
      {
        static extern(C) void _vfuncInsertTextTramp(GtkEditable* editable, const(char)* text, int length, int* position) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)editable);
          if (!_obj)
          {
            auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)editable), gid.gtk4.editable.Editable._getGType);
            if (_klass && _klass.insertText)
              return (cast(typeof(&_vfuncInsertTextTramp))_klass.insertText)(editable, text, length, position);
            return;
          }

          string _text = text.fromCString!(No.Free);

          try
          {
            _obj.vfuncInsertText(_text, length, *position);
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.vfuncInsertText");
          }
        }

        _klass.insertText = cast(typeof(_klass.insertText))&_vfuncInsertTextTramp;
        break;
      }
      case "set_selection_bounds":
      {
        static extern(C) void _vfuncSetSelectionBoundsTramp(GtkEditable* editable, int startPos, int endPos) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)editable);
          if (!_obj)
          {
            auto _klass = cast(GtkEditableInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)editable), gid.gtk4.editable.Editable._getGType);
            if (_klass && _klass.setSelectionBounds)
              return (cast(typeof(&_vfuncSetSelectionBoundsTramp))_klass.setSelectionBounds)(editable, startPos, endPos);
            return;
          }

          try
          {
            _obj.vfuncSetSelectionBounds(startPos, endPos);
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk4.editable.Editable.vfuncSetSelectionBounds");
          }
        }

        _klass.setSelectionBounds = cast(typeof(_klass.setSelectionBounds))&_vfuncSetSelectionBoundsTramp;
        break;
      }
      default:
      break;
    }
  }
}

/// Fluent builder implementation template for [gid.gtk4.editable.Editable]
template EditableGidBuilderT()
{
  static import gid.core.basictypes;
  static import gid.gtk4.editable;
  static import gid.gtk4.editable_iface_proxy;
  static import gid.gobject2.object;
  static import gid.core.utils;
  static import gid.gobject2.c.functions;
  static import gid.gobject2.c.types;
  static import gid.gobject2.dclosure;
  static import gid.gobject2.gid_builder;
  static import gid.gobject2.param_spec;
  static import gid.gobject2.value;
  static import gid.gtk4.c.functions;
  static import gid.gtk4.c.types;
  static import gid.gtk4.types;

  /**
      Set `editable` property.
      Params:
        propval = Whether the entry contents can be edited.
      Returns: Builder instance for fluent chaining
  */
  T editable(bool propval) nothrow
  {
    return setProperty("editable", propval);
  }

  /**
      Set `enableUndo` property.
      Params:
        propval = If undo/redo should be enabled for the editable.
      Returns: Builder instance for fluent chaining
  */
  T enableUndo(bool propval) nothrow
  {
    return setProperty("enable-undo", propval);
  }

  /**
      Set `maxWidthChars` property.
      Params:
        propval = The desired maximum width of the entry, in characters.
      Returns: Builder instance for fluent chaining
  */
  T maxWidthChars(int propval) nothrow
  {
    return setProperty("max-width-chars", propval);
  }

  /**
      Set `text` property.
      Params:
        propval = The contents of the entry.
      Returns: Builder instance for fluent chaining
  */
  T text(string propval) nothrow
  {
    return setProperty("text", propval);
  }

  /**
      Set `widthChars` property.
      Params:
        propval = Number of characters to leave space for in the entry.
      Returns: Builder instance for fluent chaining
  */
  T widthChars(int propval) nothrow
  {
    return setProperty("width-chars", propval);
  }

  /**
      Set `xalign` property.
      Params:
        propval = The horizontal alignment, from 0 (left) to 1 (right).
          
          Reversed for RTL layouts.
      Returns: Builder instance for fluent chaining
  */
  T xalign(float propval) nothrow
  {
    return setProperty("xalign", propval);
  }
}
