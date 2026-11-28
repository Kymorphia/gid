/// Module for [FontChooser] interface
module gid.gtk4.font_chooser;

public import gid.core.basictypes;
public import gid.gtk4.font_chooser_iface_proxy;
import gid.core.utils;
import gid.gobject2.dclosure;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid.gtk4.c.functions;
import gid.gtk4.c.types;
import gid.gtk4.types;
import gid.pango1.font_description;
import gid.pango1.font_face;
import gid.pango1.font_family;
import gid.pango1.font_map;

/**
    [gid.gtk4.font_chooser.FontChooser] is an interface that can be implemented by widgets
    for choosing fonts.
    
    In GTK, the main objects that implement this interface are
    [gid.gtk4.font_chooser_widget.FontChooserWidget], [gid.gtk4.font_chooser_dialog.FontChooserDialog] and
    [gid.gtk4.font_button.FontButton].

    Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
      instead
*/
@gidGir("FontChooser", "FontChooserIface")
interface FontChooser : GidWrap
{

  /** */
  static GType _getGType() nothrow
  {
    import gid.core.loader : gidSymbolNotFound;
    return cast(void function())gtk_font_chooser_get_type != &gidSymbolNotFound ? gtk_font_chooser_get_type() : cast(GType)0;
  }

  /**
      Get `font` property.
      Returns: The font description as a string, e.g. "Sans Italic 12".
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property string font() nothrow;

  /**
      Set `font` property.
      Params:
        propval = The font description as a string, e.g. "Sans Italic 12".
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property void font(string propval) nothrow;

  /**
      Get `fontDesc` property.
      Returns: The font description as a [gid.pango1.font_description.FontDescription].
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property gid.pango1.font_description.FontDescription fontDesc() nothrow;

  /**
      Set `fontDesc` property.
      Params:
        propval = The font description as a [gid.pango1.font_description.FontDescription].
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property void fontDesc(gid.pango1.font_description.FontDescription propval) nothrow;

  /**
      Get `fontFeatures` property.
      Returns: The selected font features.
        
        The format of the string is compatible with
        CSS and with Pango attributes.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property string fontFeatures() nothrow;

  /**
      Get `language` property.
      Returns: The language for which the font features were selected.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property string language() nothrow;

  /**
      Set `language` property.
      Params:
        propval = The language for which the font features were selected.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property void language(string propval) nothrow;

  /**
      Get `level` property.
      Returns: The level of granularity to offer for selecting fonts.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property gid.gtk4.types.FontChooserLevel level() nothrow;

  /**
      Set `level` property.
      Params:
        propval = The level of granularity to offer for selecting fonts.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property void level(gid.gtk4.types.FontChooserLevel propval) nothrow;

  /**
      Get `previewText` property.
      Returns: The string with which to preview the font.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property string previewText() nothrow;

  /**
      Set `previewText` property.
      Params:
        propval = The string with which to preview the font.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property void previewText(string propval) nothrow;

  /**
      Get `showPreviewEntry` property.
      Returns: Whether to show an entry to change the preview text.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property bool showPreviewEntry() nothrow;

  /**
      Set `showPreviewEntry` property.
      Params:
        propval = Whether to show an entry to change the preview text.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  @property void showPreviewEntry(bool propval) nothrow;

  /// GObject properties of this interface (used by DigSubclass)
  alias _gidIfaceProperties = imported!"std.meta".AliasSeq!(
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("font", "font", string, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("font-desc", "fontDesc", gid.pango1.font_description.FontDescription, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("font-features", "fontFeatures", string, true, false, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("language", "language", string, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("level", "level", gid.gtk4.types.FontChooserLevel, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("preview-text", "previewText", string, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("show-preview-entry", "showPreviewEntry", bool, true, true, false)
  );








  /**
      Gets the currently-selected font name.
      
      Note that this can be a different string than what you set with
      [gid.gtk4.font_chooser.FontChooser.setFont], as the font chooser widget may
      normalize font names and thus return a string with a different
      structure. For example, “Helvetica Italic Bold 12” could be
      normalized to “Helvetica Bold Italic 12”.
      
      Use [gid.pango1.font_description.FontDescription.equal] if you want to compare two
      font descriptions.
      Returns: A string with the name
          of the current font
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  string getFont();

  /**
      Gets the currently-selected font.
      
      Note that this can be a different string than what you set with
      [gid.gtk4.font_chooser.FontChooser.setFont], as the font chooser widget may
      normalize font names and thus return a string with a different
      structure. For example, “Helvetica Italic Bold 12” could be
      normalized to “Helvetica Bold Italic 12”.
      
      Use [gid.pango1.font_description.FontDescription.equal] if you want to compare two
      font descriptions.
      Returns: A [gid.pango1.font_description.FontDescription] for the
          current font
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  gid.pango1.font_description.FontDescription getFontDesc();

  /**
      Gets the [gid.pango1.font_face.FontFace] representing the selected font group
      details (i.e. family, slant, weight, width, etc).
      
      If the selected font is not installed, returns null.
      Returns: A [gid.pango1.font_face.FontFace] representing the
          selected font group details
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  gid.pango1.font_face.FontFace getFontFace();

  /**
      Gets the [gid.pango1.font_family.FontFamily] representing the selected font family.
      
      Font families are a collection of font faces.
      
      If the selected font is not installed, returns null.
      Returns: A [gid.pango1.font_family.FontFamily] representing the
          selected font family
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  gid.pango1.font_family.FontFamily getFontFamily();

  /**
      Gets the currently-selected font features.
      
      The format of the returned string is compatible with the
      [CSS font-feature-settings property](https://www.w3.org/TR/css-fonts-4/#font-rend-desc).
      It can be passed to [gid.pango1.attr_font_features.AttrFontFeatures.new_].
      Returns: the currently selected font features
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  string getFontFeatures();

  /**
      Gets the custom font map of this font chooser widget,
      or null if it does not have one.
      Returns: a [gid.pango1.font_map.FontMap]
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  gid.pango1.font_map.FontMap getFontMap();

  /**
      The selected font size.
      Returns: A n integer representing the selected font size,
          or -1 if no font size is selected.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  int getFontSize();

  /**
      Gets the language that is used for font features.
      Returns: the currently selected language
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  string getLanguage();

  /**
      Returns the current level of granularity for selecting fonts.
      Returns: the current granularity level
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  gid.gtk4.types.FontChooserLevel getLevel();

  /**
      Gets the text displayed in the preview area.
      Returns: the text displayed in the preview area
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  string getPreviewText();

  /**
      Returns whether the preview entry is shown or not.
      Returns: true if the preview entry is shown or false if it is hidden.
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  bool getShowPreviewEntry();

  /**
      Adds a filter function that decides which fonts to display
      in the font chooser.
  
      Params:
        filter = a [gid.gtk4.types.FontFilterFunc]
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  void setFilterFunc(gid.gtk4.types.FontFilterFunc filter = null);

  /**
      Sets the currently-selected font.
  
      Params:
        fontname = a font name like “Helvetica 12” or “Times Bold 18”
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  void setFont(string fontname);

  /**
      Sets the currently-selected font from font_desc.
  
      Params:
        fontDesc = a [gid.pango1.font_description.FontDescription]
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  void setFontDesc(gid.pango1.font_description.FontDescription fontDesc);

  /**
      Sets a custom font map to use for this font chooser widget.
      
      A custom font map can be used to present application-specific
      fonts instead of or in addition to the normal system fonts.
      
      ```c
      FcConfig *config;
      PangoFontMap *fontmap;
      
      config = FcInitLoadConfigAndFonts ();
      FcConfigAppFontAddFile (config, my_app_font_file);
      
      fontmap = pango_cairo_font_map_new_for_font_type (CAIRO_FONT_TYPE_FT);
      pango_fc_font_map_set_config (PANGO_FC_FONT_MAP (fontmap), config);
      
      gtk_font_chooser_set_font_map (font_chooser, fontmap);
      ```
      
      Note that other GTK widgets will only be able to use the
      application-specific font if it is present in the font map they use:
      
      ```c
      context = gtk_widget_get_pango_context (label);
      pango_context_set_font_map (context, fontmap);
      ```
  
      Params:
        fontmap = a [gid.pango1.font_map.FontMap]
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  void setFontMap(gid.pango1.font_map.FontMap fontmap = null);

  /**
      Sets the language to use for font features.
  
      Params:
        language = a language
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  void setLanguage(string language);

  /**
      Sets the desired level of granularity for selecting fonts.
  
      Params:
        level = the desired level of granularity
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  void setLevel(gid.gtk4.types.FontChooserLevel level);

  /**
      Sets the text displayed in the preview area.
      
      The text is used to show how the selected font looks.
  
      Params:
        text = the text to display in the preview area
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  void setPreviewText(string text);

  /**
      Shows or hides the editable preview entry.
  
      Params:
        showPreviewEntry = whether to show the editable preview entry or not
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton]
        instead
  */
  void setShowPreviewEntry(bool showPreviewEntry);

  /**
      Connect to `FontActivated` signal.
  
      Emitted when a font is activated.
        
        This usually happens when the user double clicks an item,
        or an item is selected and the user presses one of the keys
        Space, Shift+Space, Return or Enter.
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(string fontname, gid.gtk4.font_chooser.FontChooser fontChooser)`
  
          `fontname` the font name (optional)
  
          `fontChooser` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  gulong connectFontActivated(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] == string)))
  && (Parameters!T.length < 2 || (ParameterStorageClassTuple!T[1] == ParameterStorageClass.none && is(Parameters!T[1] : gid.gtk4.font_chooser.FontChooser)))
  && Parameters!T.length < 3)
  {
    extern(C) void _cmarshal(GClosure* _closure, GValue* _returnValue, uint _nParams, const(GValue)* _paramVals, void* _invocHint, void* _marshalData) nothrow
    {
      gidAttachThread();
      assert(_nParams == 2, "Unexpected number of signal parameters");
      auto _dClosure = cast(DGClosure!T*)_closure;
      Tuple!(Parameters!T) _paramTuple;

      static if (Parameters!T.length > 0)
        _paramTuple[0] = getVal!(Parameters!T[0])(&_paramVals[1]);

      static if (Parameters!T.length > 1)
        _paramTuple[1] = getVal!(Parameters!T[1])(&_paramVals[0]);

      try
      {
        _dClosure.cb(_paramTuple[]);
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid.gtk4.font_chooser.FontChooser.fontActivated");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("font-activated", closure, after);
  }
}

/// Fluent builder implementation template for [gid.gtk4.font_chooser.FontChooser]
interface FontChooserGidBuilderImpl(T)
{

  /**
      Set `font` property.
      Params:
        propval = The font description as a string, e.g. "Sans Italic 12".
      Returns: Builder instance for fluent chaining
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  T font(string propval) nothrow;

  /**
      Set `fontDesc` property.
      Params:
        propval = The font description as a [gid.pango1.font_description.FontDescription].
      Returns: Builder instance for fluent chaining
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  T fontDesc(gid.pango1.font_description.FontDescription propval) nothrow;

  /**
      Set `language` property.
      Params:
        propval = The language for which the font features were selected.
      Returns: Builder instance for fluent chaining
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  T language(string propval) nothrow;

  /**
      Set `level` property.
      Params:
        propval = The level of granularity to offer for selecting fonts.
      Returns: Builder instance for fluent chaining
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  T level(gid.gtk4.types.FontChooserLevel propval) nothrow;

  /**
      Set `previewText` property.
      Params:
        propval = The string with which to preview the font.
      Returns: Builder instance for fluent chaining
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  T previewText(string propval) nothrow;

  /**
      Set `showPreviewEntry` property.
      Params:
        propval = Whether to show an entry to change the preview text.
      Returns: Builder instance for fluent chaining
  
      Deprecated: Use [gid.gtk4.font_dialog.FontDialog] and [gid.gtk4.font_dialog_button.FontDialogButton] instead
  */
  T showPreviewEntry(bool propval) nothrow;
}
