/// Module for [FileChooser] interface
module gid.gtk3.file_chooser;

public import gid.core.basictypes;
public import gid.gtk3.file_chooser_iface_proxy;
import gid.core.utils;
import gid.gio2.file;
import gid.glib2.error;
import gid.gobject2.dclosure;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid.gtk3.c.functions;
import gid.gtk3.c.types;
import gid.gtk3.file_filter;
import gid.gtk3.types;
import gid.gtk3.widget;

/**
    #GtkFileChooser is an interface that can be implemented by file
    selection widgets.  In GTK+, the main objects that implement this
    interface are #GtkFileChooserWidget, #GtkFileChooserDialog, and
    #GtkFileChooserButton.  You do not need to write an object that
    implements the #GtkFileChooser interface unless you are trying to
    adapt an existing file selector to expose a standard programming
    interface.
    
    #GtkFileChooser allows for shortcuts to various places in the filesystem.
    In the default implementation these are displayed in the left pane. It
    may be a bit confusing at first that these shortcuts come from various
    sources and in various flavours, so lets explain the terminology here:
    
    - Bookmarks: are created by the user, by dragging folders from the
      right pane to the left pane, or by using the “Add”. Bookmarks
      can be renamed and deleted by the user.
    
    - Shortcuts: can be provided by the application. For example, a Paint
      program may want to add a shortcut for a Clipart folder. Shortcuts
      cannot be modified by the user.
    
    - Volumes: are provided by the underlying filesystem abstraction. They are
      the “roots” of the filesystem.
    
    # File Names and Encodings
    
    When the user is finished selecting files in a
    #GtkFileChooser, your program can get the selected names
    either as filenames or as URIs.  For URIs, the normal escaping
    rules are applied if the URI contains non-ASCII characters.
    However, filenames are always returned in
    the character set specified by the
    `G_FILENAME_ENCODING` environment variable.
    Please see the GLib documentation for more details about this
    variable.
    
    This means that while you can pass the result of
    [gid.gtk3.file_chooser.FileChooser.getFilename] to [gid.glib2.global.open] or [gid.glib2.global.fopen],
    you may not be able to directly set it as the text of a
    #GtkLabel widget unless you convert it first to UTF-8,
    which all GTK+ widgets expect. You should use [gid.glib2.global.filenameToUtf8]
    to convert filenames into strings that can be passed to GTK+
    widgets.
    
    # Adding a Preview Widget
    
    You can add a custom preview widget to a file chooser and then
    get notification about when the preview needs to be updated.
    To install a preview widget, use
    [gid.gtk3.file_chooser.FileChooser.setPreviewWidget].  Then, connect to the
    #GtkFileChooser::update-preview signal to get notified when
    you need to update the contents of the preview.
    
    Your callback should use
    [gid.gtk3.file_chooser.FileChooser.getPreviewFilename] to see what needs
    previewing.  Once you have generated the preview for the
    corresponding file, you must call
    [gid.gtk3.file_chooser.FileChooser.setPreviewWidgetActive] with a boolean
    flag that indicates whether your callback could successfully
    generate a preview.
    
    ## Example: Using a Preview Widget ## {#gtkfilechooser-preview}
    ```c
    {
      GtkImage *preview;
    
      ...
    
      preview = gtk_image_new ();
    
      gtk_file_chooser_set_preview_widget (my_file_chooser, preview);
      g_signal_connect (my_file_chooser, "update-preview",
    		    G_CALLBACK (update_preview_cb), preview);
    }
    
    static void
    update_preview_cb (GtkFileChooser *file_chooser, gpointer data)
    {
      GtkWidget *preview;
      char *filename;
      GdkPixbuf *pixbuf;
      gboolean have_preview;
    
      preview = GTK_WIDGET (data);
      filename = gtk_file_chooser_get_preview_filename (file_chooser);
    
      pixbuf = gdk_pixbuf_new_from_file_at_size (filename, 128, 128, NULL);
      have_preview = (pixbuf != NULL);
      g_free (filename);
    
      gtk_image_set_from_pixbuf (GTK_IMAGE (preview), pixbuf);
      if (pixbuf)
        g_object_unref (pixbuf);
    
      gtk_file_chooser_set_preview_widget_active (file_chooser, have_preview);
    }
    ```
    
    # Adding Extra Widgets
    
    You can add extra widgets to a file chooser to provide options
    that are not present in the default design.  For example, you
    can add a toggle button to give the user the option to open a
    file in read-only mode.  You can use
    [gid.gtk3.file_chooser.FileChooser.setExtraWidget] to insert additional
    widgets in a file chooser.
    
    An example for adding extra widgets:
    ```c
    
      GtkWidget *toggle;
    
      ...
    
      toggle = gtk_check_button_new_with_label ("Open file read-only");
      gtk_widget_show (toggle);
      gtk_file_chooser_set_extra_widget (my_file_chooser, toggle);
    }
    ```
    
    If you want to set more than one extra widget in the file
    chooser, you can a container such as a #GtkBox or a #GtkGrid
    and include your widgets in it.  Then, set the container as
    the whole extra widget.
*/
@gidGir("FileChooser")
interface FileChooser : GidWrap
{

  /** */
  static GType _getGType() nothrow
  {
    import gid.core.loader : gidSymbolNotFound;
    return cast(void function())gtk_file_chooser_get_type != &gidSymbolNotFound ? gtk_file_chooser_get_type() : cast(GType)0;
  }

  /** */
  @property gid.gtk3.types.FileChooserAction action() nothrow;

  /** */
  @property void action(gid.gtk3.types.FileChooserAction propval) nothrow;

  /**
      Get `createFolders` property.
      Returns: Whether a file chooser not in [gid.gtk4.types.FileChooserAction.Open] mode
        will offer the user to create new folders.
  */
  @property bool createFolders() nothrow;

  /**
      Set `createFolders` property.
      Params:
        propval = Whether a file chooser not in [gid.gtk4.types.FileChooserAction.Open] mode
          will offer the user to create new folders.
  */
  @property void createFolders(bool propval) nothrow;

  /**
      Get `doOverwriteConfirmation` property.
      Returns: Whether a file chooser in [gid.gtk4.types.FileChooserAction.Save] mode
        will present an overwrite confirmation dialog if the user
        selects a file name that already exists.
  */
  @property bool doOverwriteConfirmation() nothrow;

  /**
      Set `doOverwriteConfirmation` property.
      Params:
        propval = Whether a file chooser in [gid.gtk4.types.FileChooserAction.Save] mode
          will present an overwrite confirmation dialog if the user
          selects a file name that already exists.
  */
  @property void doOverwriteConfirmation(bool propval) nothrow;

  /** */
  @property gid.gtk3.widget.Widget extraWidget() nothrow;

  /** */
  @property void extraWidget(gid.gtk3.widget.Widget propval) nothrow;

  /** */
  @property gid.gtk3.file_filter.FileFilter filter() nothrow;

  /** */
  @property void filter(gid.gtk3.file_filter.FileFilter propval) nothrow;

  /** */
  @property bool localOnly() nothrow;

  /** */
  @property void localOnly(bool propval) nothrow;

  /** */
  @property gid.gtk3.widget.Widget previewWidget() nothrow;

  /** */
  @property void previewWidget(gid.gtk3.widget.Widget propval) nothrow;

  /** */
  @property bool previewWidgetActive() nothrow;

  /** */
  @property void previewWidgetActive(bool propval) nothrow;

  /** */
  @property bool selectMultiple() nothrow;

  /** */
  @property void selectMultiple(bool propval) nothrow;

  /** */
  @property bool showHidden() nothrow;

  /** */
  @property void showHidden(bool propval) nothrow;

  /** */
  @property bool usePreviewLabel() nothrow;

  /** */
  @property void usePreviewLabel(bool propval) nothrow;

  /// GObject properties of this interface (used by DigSubclass)
  alias _gidIfaceProperties = imported!"std.meta".AliasSeq!(
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("action", "action", gid.gtk3.types.FileChooserAction, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("create-folders", "createFolders", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("do-overwrite-confirmation", "doOverwriteConfirmation", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("extra-widget", "extraWidget", gid.gtk3.widget.Widget, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("filter", "filter", gid.gtk3.file_filter.FileFilter, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("local-only", "localOnly", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("preview-widget", "previewWidget", gid.gtk3.widget.Widget, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("preview-widget-active", "previewWidgetActive", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("select-multiple", "selectMultiple", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("show-hidden", "showHidden", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("use-preview-label", "usePreviewLabel", bool, true, true, false)
  );

  /**
      Adds a 'choice' to the file chooser. This is typically implemented
      as a combobox or, for boolean choices, as a checkbutton. You can select
      a value using [gid.gtk4.file_chooser.FileChooser.setChoice] before the dialog is shown,
      and you can obtain the user-selected value in the ::response signal handler
      using [gid.gtk4.file_chooser.FileChooser.getChoice].
      
      Compare [gid.gtk3.file_chooser.FileChooser.setExtraWidget].
  
      Params:
        id = id for the added choice
        label = user-visible label for the added choice
        options = ids for the options of the choice, or null for a boolean choice
        optionLabels = user-visible labels for the options, must be the same length as options
  */
  void addChoice(string id, string label, string[] options = null, string[] optionLabels = null);

  /**
      Adds filter to the list of filters that the user can select between.
      When a filter is selected, only files that are passed by that
      filter are displayed.
      
      Note that the chooser takes ownership of the filter, so you have to
      ref and sink it if you want to keep a reference.
  
      Params:
        filter = a #GtkFileFilter
  */
  void addFilter(gid.gtk3.file_filter.FileFilter filter);

  /**
      Adds a folder to be displayed with the shortcut folders in a file chooser.
      Note that shortcut folders do not get saved, as they are provided by the
      application.  For example, you can use this to add a
      “/usr/share/mydrawprogram/Clipart” folder to the volume list.
  
      Params:
        folder = filename of the folder to add
      Returns: true if the folder could be added successfully, false
        otherwise.  In the latter case, the error will be set as appropriate.
      Throws: [ErrorWrap]
  */
  bool addShortcutFolder(string folder);

  /**
      Adds a folder URI to be displayed with the shortcut folders in a file
      chooser.  Note that shortcut folders do not get saved, as they are provided
      by the application.  For example, you can use this to add a
      “file:///usr/share/mydrawprogram/Clipart” folder to the volume list.
  
      Params:
        uri = URI of the folder to add
      Returns: true if the folder could be added successfully, false
        otherwise.  In the latter case, the error will be set as appropriate.
      Throws: [ErrorWrap]
  */
  bool addShortcutFolderUri(string uri);

  /**
      Gets the type of operation that the file chooser is performing; see
      [gid.gtk4.file_chooser.FileChooser.setAction].
      Returns: the action that the file selector is performing
  */
  gid.gtk3.types.FileChooserAction getAction();

  /**
      Gets the currently selected option in the 'choice' with the given ID.
  
      Params:
        id = the ID of the choice to get
      Returns: the ID of the currenly selected option
  */
  string getChoice(string id);

  /**
      Gets whether file choser will offer to create new folders.
      See [gid.gtk4.file_chooser.FileChooser.setCreateFolders].
      Returns: true if the Create Folder button should be displayed.
  */
  bool getCreateFolders();

  /**
      Gets the current folder of chooser as a local filename.
      See [gid.gtk4.file_chooser.FileChooser.setCurrentFolder].
      
      Note that this is the folder that the file chooser is currently displaying
      (e.g. "/home/username/Documents"), which is not the same
      as the currently-selected folder if the chooser is in
      [gid.gtk4.types.FileChooserAction.SelectFolder] mode
      (e.g. "/home/username/Documents/selected-folder/".  To get the
      currently-selected folder in that mode, use [gid.gtk3.file_chooser.FileChooser.getUri] as the
      usual way to get the selection.
      Returns: the full path of the current
        folder, or null if the current path cannot be represented as a local
        filename.  Free with [gid.glib2.global.gfree].  This function will also return
        null if the file chooser was unable to load the last folder that
        was requested from it; for example, as would be for calling
        [gid.gtk4.file_chooser.FileChooser.setCurrentFolder] on a nonexistent folder.
  */
  string getCurrentFolder();

  /**
      Gets the current folder of chooser as #GFile.
      See [gid.gtk3.file_chooser.FileChooser.getCurrentFolderUri].
      Returns: the #GFile for the current folder.
  */
  gid.gio2.file.File getCurrentFolderFile();

  /**
      Gets the current folder of chooser as an URI.
      See [gid.gtk3.file_chooser.FileChooser.setCurrentFolderUri].
      
      Note that this is the folder that the file chooser is currently displaying
      (e.g. "file:///home/username/Documents"), which is not the same
      as the currently-selected folder if the chooser is in
      [gid.gtk4.types.FileChooserAction.SelectFolder] mode
      (e.g. "file:///home/username/Documents/selected-folder/".  To get the
      currently-selected folder in that mode, use [gid.gtk3.file_chooser.FileChooser.getUri] as the
      usual way to get the selection.
      Returns: the URI for the current folder.
        Free with [gid.glib2.global.gfree].  This function will also return null if the file chooser
        was unable to load the last folder that was requested from it; for example,
        as would be for calling [gid.gtk3.file_chooser.FileChooser.setCurrentFolderUri] on a
        nonexistent folder.
  */
  string getCurrentFolderUri();

  /**
      Gets the current name in the file selector, as entered by the user in the
      text entry for “Name”.
      
      This is meant to be used in save dialogs, to get the currently typed filename
      when the file itself does not exist yet.  For example, an application that
      adds a custom extra widget to the file chooser for “file format” may want to
      change the extension of the typed filename based on the chosen format, say,
      from “.jpg” to “.png”.
      Returns: The raw text from the file chooser’s “Name” entry.  Free this with
        [gid.glib2.global.gfree].  Note that this string is not a full pathname or URI; it is
        whatever the contents of the entry are.  Note also that this string is in
        UTF-8 encoding, which is not necessarily the system’s encoding for filenames.
  */
  string getCurrentName();

  /**
      Queries whether a file chooser is set to confirm for overwriting when the user
      types a file name that already exists.
      Returns: true if the file chooser will present a confirmation dialog;
        false otherwise.
  */
  bool getDoOverwriteConfirmation();

  /**
      Gets the current extra widget; see
      [gid.gtk3.file_chooser.FileChooser.setExtraWidget].
      Returns: the current extra widget, or null
  */
  gid.gtk3.widget.Widget getExtraWidget();

  /**
      Gets the #GFile for the currently selected file in
      the file selector. If multiple files are selected,
      one of the files will be returned at random.
      
      If the file chooser is in folder mode, this function returns the selected
      folder.
      Returns: a selected #GFile. You own the returned file;
            use [gid.gobject2.object.ObjectWrap.unref] to release it.
  */
  gid.gio2.file.File getFile();

  /**
      Gets the filename for the currently selected file in
      the file selector. The filename is returned as an absolute path. If
      multiple files are selected, one of the filenames will be returned at
      random.
      
      If the file chooser is in folder mode, this function returns the selected
      folder.
      Returns: The currently selected filename,
         or null if no file is selected, or the selected file can't
         be represented with a local filename. Free with [gid.glib2.global.gfree].
  */
  string getFilename();

  /**
      Lists all the selected files and subfolders in the current folder of
      chooser. The returned names are full absolute paths. If files in the current
      folder cannot be represented as local filenames they will be ignored. (See
      [gid.gtk3.file_chooser.FileChooser.getUris])
      Returns: a #GSList
           containing the filenames of all selected files and subfolders in
           the current folder. Free the returned list with [gid.glib2.slist.SList.free],
           and the filenames with [gid.glib2.global.gfree].
  */
  string[] getFilenames();

  /**
      Lists all the selected files and subfolders in the current folder of chooser
      as #GFile. An internal function, see [gid.gtk3.file_chooser.FileChooser.getUris].
      Returns: a #GSList
          containing a #GFile for each selected file and subfolder in the
          current folder.  Free the returned list with [gid.glib2.slist.SList.free], and
          the files with [gid.gobject2.object.ObjectWrap.unref].
  */
  gid.gio2.file.File[] getFiles();

  /**
      Gets the current filter; see [gid.gtk4.file_chooser.FileChooser.setFilter].
      Returns: the current filter, or null
  */
  gid.gtk3.file_filter.FileFilter getFilter();

  /**
      Gets whether only local files can be selected in the
      file selector. See [gid.gtk3.file_chooser.FileChooser.setLocalOnly]
      Returns: true if only local files can be selected.
  */
  bool getLocalOnly();

  /**
      Gets the #GFile that should be previewed in a custom preview
      Internal function, see [gid.gtk3.file_chooser.FileChooser.getPreviewUri].
      Returns: the #GFile for the file to preview,
            or null if no file is selected. Free with [gid.gobject2.object.ObjectWrap.unref].
  */
  gid.gio2.file.File getPreviewFile();

  /**
      Gets the filename that should be previewed in a custom preview
      widget. See [gid.gtk3.file_chooser.FileChooser.setPreviewWidget].
      Returns: the filename to preview, or null if
         no file is selected, or if the selected file cannot be represented
         as a local filename. Free with [gid.glib2.global.gfree]
  */
  string getPreviewFilename();

  /**
      Gets the URI that should be previewed in a custom preview
      widget. See [gid.gtk3.file_chooser.FileChooser.setPreviewWidget].
      Returns: the URI for the file to preview,
            or null if no file is selected. Free with [gid.glib2.global.gfree].
  */
  string getPreviewUri();

  /**
      Gets the current preview widget; see
      [gid.gtk3.file_chooser.FileChooser.setPreviewWidget].
      Returns: the current preview widget, or null
  */
  gid.gtk3.widget.Widget getPreviewWidget();

  /**
      Gets whether the preview widget set by [gid.gtk3.file_chooser.FileChooser.setPreviewWidget]
      should be shown for the current filename. See
      [gid.gtk3.file_chooser.FileChooser.setPreviewWidgetActive].
      Returns: true if the preview widget is active for the current filename.
  */
  bool getPreviewWidgetActive();

  /**
      Gets whether multiple files can be selected in the file
      selector. See [gid.gtk4.file_chooser.FileChooser.setSelectMultiple].
      Returns: true if multiple files can be selected.
  */
  bool getSelectMultiple();

  /**
      Gets whether hidden files and folders are displayed in the file selector.
      See [gid.gtk3.file_chooser.FileChooser.setShowHidden].
      Returns: true if hidden files and folders are displayed.
  */
  bool getShowHidden();

  /**
      Gets the URI for the currently selected file in
      the file selector. If multiple files are selected,
      one of the filenames will be returned at random.
      
      If the file chooser is in folder mode, this function returns the selected
      folder.
      Returns: The currently selected URI, or null
           if no file is selected. If [gid.gtk3.file_chooser.FileChooser.setLocalOnly] is set to
           true (the default) a local URI will be returned for any FUSE locations.
           Free with [gid.glib2.global.gfree]
  */
  string getUri();

  /**
      Lists all the selected files and subfolders in the current folder of
      chooser. The returned names are full absolute URIs.
      Returns: a #GSList containing the URIs of all selected
          files and subfolders in the current folder. Free the returned list
          with [gid.glib2.slist.SList.free], and the filenames with [gid.glib2.global.gfree].
  */
  string[] getUris();

  /**
      Gets whether a stock label should be drawn with the name of the previewed
      file.  See [gid.gtk3.file_chooser.FileChooser.setUsePreviewLabel].
      Returns: true if the file chooser is set to display a label with the
        name of the previewed file, false otherwise.
  */
  bool getUsePreviewLabel();

  /**
      Lists the current set of user-selectable filters; see
      [gid.gtk4.file_chooser.FileChooser.addFilter], [gid.gtk4.file_chooser.FileChooser.removeFilter].
      Returns: a
         #GSList containing the current set of user selectable filters. The
         contents of the list are owned by GTK+, but you must free the list
         itself with [gid.glib2.slist.SList.free] when you are done with it.
  */
  gid.gtk3.file_filter.FileFilter[] listFilters();

  /**
      Queries the list of shortcut folders in the file chooser, as set by
      [gid.gtk3.file_chooser.FileChooser.addShortcutFolderUri].
      Returns: A list of
        folder URIs, or null if there are no shortcut folders.  Free the
        returned list with [gid.glib2.slist.SList.free], and the URIs with [gid.glib2.global.gfree].
  */
  string[] listShortcutFolderUris();

  /**
      Queries the list of shortcut folders in the file chooser, as set by
      [gid.gtk4.file_chooser.FileChooser.addShortcutFolder].
      Returns: A list
        of folder filenames, or null if there are no shortcut folders.
        Free the returned list with [gid.glib2.slist.SList.free], and the filenames with
        [gid.glib2.global.gfree].
  */
  string[] listShortcutFolders();

  /**
      Removes a 'choice' that has been added with [gid.gtk4.file_chooser.FileChooser.addChoice].
  
      Params:
        id = the ID of the choice to remove
  */
  void removeChoice(string id);

  /**
      Removes filter from the list of filters that the user can select between.
  
      Params:
        filter = a #GtkFileFilter
  */
  void removeFilter(gid.gtk3.file_filter.FileFilter filter);

  /**
      Removes a folder from a file chooser’s list of shortcut folders.
  
      Params:
        folder = filename of the folder to remove
      Returns: true if the operation succeeds, false otherwise.
        In the latter case, the error will be set as appropriate.
        
        See also: [gid.gtk4.file_chooser.FileChooser.addShortcutFolder]
      Throws: [ErrorWrap]
  */
  bool removeShortcutFolder(string folder);

  /**
      Removes a folder URI from a file chooser’s list of shortcut folders.
  
      Params:
        uri = URI of the folder to remove
      Returns: true if the operation succeeds, false otherwise.
        In the latter case, the error will be set as appropriate.
        
        See also: [gid.gtk3.file_chooser.FileChooser.addShortcutFolderUri]
      Throws: [ErrorWrap]
  */
  bool removeShortcutFolderUri(string uri);

  /**
      Selects all the files in the current folder of a file chooser.
  */
  void selectAll();

  /**
      Selects the file referred to by file. An internal function. See
      _gtk_file_chooser_select_uri().
  
      Params:
        file = the file to select
      Returns: Not useful.
      Throws: [ErrorWrap]
  */
  bool selectFile(gid.gio2.file.File file);

  /**
      Selects a filename. If the file name isn’t in the current
      folder of chooser, then the current folder of chooser will
      be changed to the folder containing filename.
  
      Params:
        filename = the filename to select
      Returns: Not useful.
        
        See also: [gid.gtk3.file_chooser.FileChooser.setFilename]
  */
  bool selectFilename(string filename);

  /**
      Selects the file to by uri. If the URI doesn’t refer to a
      file in the current folder of chooser, then the current folder of
      chooser will be changed to the folder containing filename.
  
      Params:
        uri = the URI to select
      Returns: Not useful.
  */
  bool selectUri(string uri);

  /**
      Sets the type of operation that the chooser is performing; the
      user interface is adapted to suit the selected action. For example,
      an option to create a new folder might be shown if the action is
      [gid.gtk4.types.FileChooserAction.Save] but not if the action is
      [gid.gtk4.types.FileChooserAction.Open].
  
      Params:
        action = the action that the file selector is performing
  */
  void setAction(gid.gtk3.types.FileChooserAction action);

  /**
      Selects an option in a 'choice' that has been added with
      [gid.gtk4.file_chooser.FileChooser.addChoice]. For a boolean choice, the
      possible options are "true" and "false".
  
      Params:
        id = the ID of the choice to set
        option = the ID of the option to select
  */
  void setChoice(string id, string option);

  /**
      Sets whether file choser will offer to create new folders.
      This is only relevant if the action is not set to be
      [gid.gtk4.types.FileChooserAction.Open].
  
      Params:
        createFolders = true if the Create Folder button should be displayed
  */
  void setCreateFolders(bool createFolders);

  /**
      Sets the current folder for chooser from a local filename.
      The user will be shown the full contents of the current folder,
      plus user interface elements for navigating to other folders.
      
      In general, you should not use this function.  See the
      [section on setting up a file chooser dialog][gtkfilechooserdialog-setting-up]
      for the rationale behind this.
  
      Params:
        filename = the full path of the new current folder
      Returns: Not useful.
  */
  bool setCurrentFolder(string filename);

  /**
      Sets the current folder for chooser from a #GFile.
      Internal function, see [gid.gtk3.file_chooser.FileChooser.setCurrentFolderUri].
  
      Params:
        file = the #GFile for the new folder
      Returns: true if the folder could be changed successfully, false
        otherwise.
      Throws: [ErrorWrap]
  */
  bool setCurrentFolderFile(gid.gio2.file.File file);

  /**
      Sets the current folder for chooser from an URI.
      The user will be shown the full contents of the current folder,
      plus user interface elements for navigating to other folders.
      
      In general, you should not use this function.  See the
      [section on setting up a file chooser dialog][gtkfilechooserdialog-setting-up]
      for the rationale behind this.
  
      Params:
        uri = the URI for the new current folder
      Returns: true if the folder could be changed successfully, false
        otherwise.
  */
  bool setCurrentFolderUri(string uri);

  /**
      Sets the current name in the file selector, as if entered
      by the user. Note that the name passed in here is a UTF-8
      string rather than a filename. This function is meant for
      such uses as a suggested name in a “Save As...” dialog.  You can
      pass “Untitled.doc” or a similarly suitable suggestion for the name.
      
      If you want to preselect a particular existing file, you should use
      [gid.gtk3.file_chooser.FileChooser.setFilename] or [gid.gtk3.file_chooser.FileChooser.setUri] instead.
      Please see the documentation for those functions for an example of using
      [gid.gtk4.file_chooser.FileChooser.setCurrentName] as well.
  
      Params:
        name = the filename to use, as a UTF-8 string
  */
  void setCurrentName(string name);

  /**
      Sets whether a file chooser in [gid.gtk4.types.FileChooserAction.Save] mode will present
      a confirmation dialog if the user types a file name that already exists.  This
      is false by default.
      
      If set to true, the chooser will emit the
      #GtkFileChooser::confirm-overwrite signal when appropriate.
      
      If all you need is the stock confirmation dialog, set this property to true.
      You can override the way confirmation is done by actually handling the
      #GtkFileChooser::confirm-overwrite signal; please refer to its documentation
      for the details.
  
      Params:
        doOverwriteConfirmation = whether to confirm overwriting in save mode
  */
  void setDoOverwriteConfirmation(bool doOverwriteConfirmation);

  /**
      Sets an application-supplied widget to provide extra options to the user.
  
      Params:
        extraWidget = widget for extra options
  */
  void setExtraWidget(gid.gtk3.widget.Widget extraWidget);

  /**
      Sets file as the current filename for the file chooser, by changing
      to the file’s parent folder and actually selecting the file in list.  If
      the chooser is in [gid.gtk4.types.FileChooserAction.Save] mode, the file’s base name
      will also appear in the dialog’s file name entry.
      
      If the file name isn’t in the current folder of chooser, then the current
      folder of chooser will be changed to the folder containing filename. This
      is equivalent to a sequence of [gid.gtk3.file_chooser.FileChooser.unselectAll] followed by
      [gid.gtk3.file_chooser.FileChooser.selectFilename].
      
      Note that the file must exist, or nothing will be done except
      for the directory change.
      
      If you are implementing a save dialog,
      you should use this function if you already have a file name to which the
      user may save; for example, when the user opens an existing file and then
      does Save As...  If you don’t have
      a file name already — for example, if the user just created a new
      file and is saving it for the first time, do not call this function.
      Instead, use something similar to this:
      ```c
      if (document_is_new)
        {
          // the user just created a new document
          gtk_file_chooser_set_current_folder_file (chooser, default_file_for_saving);
          gtk_file_chooser_set_current_name (chooser, "Untitled document");
        }
      else
        {
          // the user edited an existing document
          gtk_file_chooser_set_file (chooser, existing_file);
        }
      ```
  
      Params:
        file = the #GFile to set as current
      Returns: Not useful.
      Throws: [ErrorWrap]
  */
  bool setFile(gid.gio2.file.File file);

  /**
      Sets filename as the current filename for the file chooser, by changing to
      the file’s parent folder and actually selecting the file in list; all other
      files will be unselected.  If the chooser is in
      [gid.gtk4.types.FileChooserAction.Save] mode, the file’s base name will also appear in
      the dialog’s file name entry.
      
      Note that the file must exist, or nothing will be done except
      for the directory change.
      
      You should use this function only when implementing a save
      dialog for which you already have a file name to which
      the user may save.  For example, when the user opens an existing file and
      then does Save As... to save a copy or
      a modified version.  If you don’t have a file name already — for
      example, if the user just created a new file and is saving it for the first
      time, do not call this function.  Instead, use something similar to this:
      ```c
      if (document_is_new)
        {
          // the user just created a new document
          gtk_file_chooser_set_current_name (chooser, "Untitled document");
        }
      else
        {
          // the user edited an existing document
          gtk_file_chooser_set_filename (chooser, existing_filename);
        }
      ```
      
      In the first case, the file chooser will present the user with useful suggestions
      as to where to save his new file.  In the second case, the file’s existing location
      is already known, so the file chooser will use it.
  
      Params:
        filename = the filename to set as current
      Returns: Not useful.
  */
  bool setFilename(string filename);

  /**
      Sets the current filter; only the files that pass the
      filter will be displayed. If the user-selectable list of filters
      is non-empty, then the filter should be one of the filters
      in that list. Setting the current filter when the list of
      filters is empty is useful if you want to restrict the displayed
      set of files without letting the user change it.
  
      Params:
        filter = a #GtkFileFilter
  */
  void setFilter(gid.gtk3.file_filter.FileFilter filter);

  /**
      Sets whether only local files can be selected in the
      file selector. If local_only is true (the default),
      then the selected file or files are guaranteed to be
      accessible through the operating systems native file
      system and therefore the application only
      needs to worry about the filename functions in
      #GtkFileChooser, like [gid.gtk3.file_chooser.FileChooser.getFilename],
      rather than the URI functions like
      [gid.gtk3.file_chooser.FileChooser.getUri],
      
      On some systems non-native files may still be
      available using the native filesystem via a userspace
      filesystem (FUSE).
  
      Params:
        localOnly = true if only local files can be selected
  */
  void setLocalOnly(bool localOnly);

  /**
      Sets an application-supplied widget to use to display a custom preview
      of the currently selected file. To implement a preview, after setting the
      preview widget, you connect to the #GtkFileChooser::update-preview
      signal, and call [gid.gtk3.file_chooser.FileChooser.getPreviewFilename] or
      [gid.gtk3.file_chooser.FileChooser.getPreviewUri] on each change. If you can
      display a preview of the new file, update your widget and
      set the preview active using [gid.gtk3.file_chooser.FileChooser.setPreviewWidgetActive].
      Otherwise, set the preview inactive.
      
      When there is no application-supplied preview widget, or the
      application-supplied preview widget is not active, the file chooser
      will display no preview at all.
  
      Params:
        previewWidget = widget for displaying preview.
  */
  void setPreviewWidget(gid.gtk3.widget.Widget previewWidget);

  /**
      Sets whether the preview widget set by
      [gid.gtk3.file_chooser.FileChooser.setPreviewWidget] should be shown for the
      current filename. When active is set to false, the file chooser
      may display an internally generated preview of the current file
      or it may display no preview at all. See
      [gid.gtk3.file_chooser.FileChooser.setPreviewWidget] for more details.
  
      Params:
        active = whether to display the user-specified preview widget
  */
  void setPreviewWidgetActive(bool active);

  /**
      Sets whether multiple files can be selected in the file selector.  This is
      only relevant if the action is set to be [gid.gtk4.types.FileChooserAction.Open] or
      [gid.gtk4.types.FileChooserAction.SelectFolder].
  
      Params:
        selectMultiple = true if multiple files can be selected.
  */
  void setSelectMultiple(bool selectMultiple);

  /**
      Sets whether hidden files and folders are displayed in the file selector.
  
      Params:
        showHidden = true if hidden files and folders should be displayed.
  */
  void setShowHidden(bool showHidden);

  /**
      Sets the file referred to by uri as the current file for the file chooser,
      by changing to the URI’s parent folder and actually selecting the URI in the
      list.  If the chooser is [gid.gtk4.types.FileChooserAction.Save] mode, the URI’s base
      name will also appear in the dialog’s file name entry.
      
      Note that the URI must exist, or nothing will be done except for the
      directory change.
      
      You should use this function only when implementing a save
      dialog for which you already have a file name to which
      the user may save.  For example, when the user opens an existing file and then
      does Save As... to save a copy or a
      modified version.  If you don’t have a file name already — for example,
      if the user just created a new file and is saving it for the first time, do
      not call this function.  Instead, use something similar to this:
      ```c
      if (document_is_new)
        {
          // the user just created a new document
          gtk_file_chooser_set_current_name (chooser, "Untitled document");
        }
      else
        {
          // the user edited an existing document
          gtk_file_chooser_set_uri (chooser, existing_uri);
        }
      ```
      
      
      In the first case, the file chooser will present the user with useful suggestions
      as to where to save his new file.  In the second case, the file’s existing location
      is already known, so the file chooser will use it.
  
      Params:
        uri = the URI to set as current
      Returns: Not useful.
  */
  bool setUri(string uri);

  /**
      Sets whether the file chooser should display a stock label with the name of
      the file that is being previewed; the default is true.  Applications that
      want to draw the whole preview area themselves should set this to false and
      display the name themselves in their preview widget.
      
      See also: [gid.gtk3.file_chooser.FileChooser.setPreviewWidget]
  
      Params:
        useLabel = whether to display a stock label with the name of the previewed file
  */
  void setUsePreviewLabel(bool useLabel);

  /**
      Unselects all the files in the current folder of a file chooser.
  */
  void unselectAll();

  /**
      Unselects the file referred to by file. If the file is not in the current
      directory, does not exist, or is otherwise not currently selected, does nothing.
  
      Params:
        file = a #GFile
  */
  void unselectFile(gid.gio2.file.File file);

  /**
      Unselects a currently selected filename. If the filename
      is not in the current directory, does not exist, or
      is otherwise not currently selected, does nothing.
  
      Params:
        filename = the filename to unselect
  */
  void unselectFilename(string filename);

  /**
      Unselects the file referred to by uri. If the file
      is not in the current directory, does not exist, or
      is otherwise not currently selected, does nothing.
  
      Params:
        uri = the URI to unselect
  */
  void unselectUri(string uri);

  /**
      Connect to `ConfirmOverwrite` signal.
  
      This signal gets emitted whenever it is appropriate to present a
        confirmation dialog when the user has selected a file name that
        already exists.  The signal only gets emitted when the file
        chooser is in [gid.gtk4.types.FileChooserAction.Save] mode.
        
        Most applications just need to turn on the
        #GtkFileChooser:do-overwrite-confirmation property (or call the
        [gid.gtk3.file_chooser.FileChooser.setDoOverwriteConfirmation] function), and
        they will automatically get a stock confirmation dialog.
        Applications which need to customize this behavior should do
        that, and also connect to the #GtkFileChooser::confirm-overwrite
        signal.
        
        A signal handler for this signal must return a
        #GtkFileChooserConfirmation value, which indicates the action to
        take.  If the handler determines that the user wants to select a
        different filename, it should return
        [gid.gtk3.types.FileChooserConfirmation.SelectAgain].  If it determines
        that the user is satisfied with his choice of file name, it
        should return [gid.gtk3.types.FileChooserConfirmation.AcceptFilename].
        On the other hand, if it determines that the stock confirmation
        dialog should be used, it should return
        [gid.gtk3.types.FileChooserConfirmation.Confirm]. The following example
        illustrates this.
        
        ## Custom confirmation ## {#gtkfilechooser-confirmation}
        
        ```c
        static GtkFileChooserConfirmation
        confirm_overwrite_callback (GtkFileChooser *chooser, gpointer data)
        {
          char *uri;
        
          uri = gtk_file_chooser_get_uri (chooser);
        
          if (is_uri_read_only (uri))
            {
              if (user_wants_to_replace_read_only_file (uri))
                return GTK_FILE_CHOOSER_CONFIRMATION_ACCEPT_FILENAME;
              else
                return GTK_FILE_CHOOSER_CONFIRMATION_SELECT_AGAIN;
            } else
              return GTK_FILE_CHOOSER_CONFIRMATION_CONFIRM; // fall back to the default dialog
        }
        
        ...
        
        chooser = gtk_file_chooser_dialog_new (...);
        
        gtk_file_chooser_set_do_overwrite_confirmation (GTK_FILE_CHOOSER (dialog), TRUE);
        g_signal_connect (chooser, "confirm-overwrite",
                          G_CALLBACK (confirm_overwrite_callback), NULL);
        
        if (gtk_dialog_run (chooser) == GTK_RESPONSE_ACCEPT)
                save_to_file (gtk_file_chooser_get_filename (GTK_FILE_CHOOSER (chooser));
        
        gtk_widget_destroy (chooser);
        ```
  
      Params:
        callback = signal callback delegate or function to connect
  
          `gid.gtk3.types.FileChooserConfirmation callback(gid.gtk3.file_chooser.FileChooser fileChooser)`
  
          `fileChooser` the instance the signal is connected to (optional)
  
          `Returns` a #GtkFileChooserConfirmation value that indicates which
             action to take after emitting the signal.
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectConfirmOverwrite(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == gid.gtk3.types.FileChooserConfirmation)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] : gid.gtk3.file_chooser.FileChooser)))
  && Parameters!T.length < 2)
  {
    extern(C) void _cmarshal(GClosure* _closure, GValue* _returnValue, uint _nParams, const(GValue)* _paramVals, void* _invocHint, void* _marshalData) nothrow
    {
      gidAttachThread();
      assert(_nParams == 1, "Unexpected number of signal parameters");
      auto _dClosure = cast(DGClosure!T*)_closure;
      Tuple!(Parameters!T) _paramTuple;
      gid.gtk3.types.FileChooserConfirmation _retval;

      static if (Parameters!T.length > 0)
        _paramTuple[0] = getVal!(Parameters!T[0])(&_paramVals[0]);

      try
      {
        _retval = _dClosure.cb(_paramTuple[]);
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid.gtk3.file_chooser.FileChooser.confirmOverwrite");
      }

      setVal!(gid.gtk3.types.FileChooserConfirmation)(_returnValue, _retval);
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("confirm-overwrite", closure, after);
  }

  /**
      Connect to `CurrentFolderChanged` signal.
  
      This signal is emitted when the current folder in a #GtkFileChooser
        changes.  This can happen due to the user performing some action that
        changes folders, such as selecting a bookmark or visiting a folder on the
        file list.  It can also happen as a result of calling a function to
        explicitly change the current folder in a file chooser.
        
        Normally you do not need to connect to this signal, unless you need to keep
        track of which folder a file chooser is showing.
        
        See also:  [gid.gtk4.file_chooser.FileChooser.setCurrentFolder],
        [gid.gtk4.file_chooser.FileChooser.getCurrentFolder],
        [gid.gtk3.file_chooser.FileChooser.setCurrentFolderUri],
        [gid.gtk3.file_chooser.FileChooser.getCurrentFolderUri].
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(gid.gtk3.file_chooser.FileChooser fileChooser)`
  
          `fileChooser` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectCurrentFolderChanged(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] : gid.gtk3.file_chooser.FileChooser)))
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
        gidInvokeCallbackExceptionHandler(e, "gid.gtk3.file_chooser.FileChooser.currentFolderChanged");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("current-folder-changed", closure, after);
  }

  /**
      Connect to `FileActivated` signal.
  
      This signal is emitted when the user "activates" a file in the file
        chooser.  This can happen by double-clicking on a file in the file list, or
        by pressing `Enter`.
        
        Normally you do not need to connect to this signal.  It is used internally
        by #GtkFileChooserDialog to know when to activate the default button in the
        dialog.
        
        See also: [gid.gtk3.file_chooser.FileChooser.getFilename],
        [gid.gtk3.file_chooser.FileChooser.getFilenames], [gid.gtk3.file_chooser.FileChooser.getUri],
        [gid.gtk3.file_chooser.FileChooser.getUris].
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(gid.gtk3.file_chooser.FileChooser fileChooser)`
  
          `fileChooser` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectFileActivated(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] : gid.gtk3.file_chooser.FileChooser)))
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
        gidInvokeCallbackExceptionHandler(e, "gid.gtk3.file_chooser.FileChooser.fileActivated");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("file-activated", closure, after);
  }

  /**
      Connect to `SelectionChanged` signal.
  
      This signal is emitted when there is a change in the set of selected files
        in a #GtkFileChooser.  This can happen when the user modifies the selection
        with the mouse or the keyboard, or when explicitly calling functions to
        change the selection.
        
        Normally you do not need to connect to this signal, as it is easier to wait
        for the file chooser to finish running, and then to get the list of
        selected files using the functions mentioned below.
        
        See also: [gid.gtk3.file_chooser.FileChooser.selectFilename],
        [gid.gtk3.file_chooser.FileChooser.unselectFilename], [gid.gtk3.file_chooser.FileChooser.getFilename],
        [gid.gtk3.file_chooser.FileChooser.getFilenames], [gid.gtk3.file_chooser.FileChooser.selectUri],
        [gid.gtk3.file_chooser.FileChooser.unselectUri], [gid.gtk3.file_chooser.FileChooser.getUri],
        [gid.gtk3.file_chooser.FileChooser.getUris].
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(gid.gtk3.file_chooser.FileChooser fileChooser)`
  
          `fileChooser` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectSelectionChanged(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] : gid.gtk3.file_chooser.FileChooser)))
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
        gidInvokeCallbackExceptionHandler(e, "gid.gtk3.file_chooser.FileChooser.selectionChanged");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("selection-changed", closure, after);
  }

  /**
      Connect to `UpdatePreview` signal.
  
      This signal is emitted when the preview in a file chooser should be
        regenerated.  For example, this can happen when the currently selected file
        changes.  You should use this signal if you want your file chooser to have
        a preview widget.
        
        Once you have installed a preview widget with
        [gid.gtk3.file_chooser.FileChooser.setPreviewWidget], you should update it when this
        signal is emitted.  You can use the functions
        [gid.gtk3.file_chooser.FileChooser.getPreviewFilename] or
        [gid.gtk3.file_chooser.FileChooser.getPreviewUri] to get the name of the file to preview.
        Your widget may not be able to preview all kinds of files; your callback
        must call [gid.gtk3.file_chooser.FileChooser.setPreviewWidgetActive] to inform the file
        chooser about whether the preview was generated successfully or not.
        
        Please see the example code in
        [Using a Preview Widget][gtkfilechooser-preview].
        
        See also: [gid.gtk3.file_chooser.FileChooser.setPreviewWidget],
        [gid.gtk3.file_chooser.FileChooser.setPreviewWidgetActive],
        [gid.gtk3.file_chooser.FileChooser.setUsePreviewLabel],
        [gid.gtk3.file_chooser.FileChooser.getPreviewFilename],
        [gid.gtk3.file_chooser.FileChooser.getPreviewUri].
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(gid.gtk3.file_chooser.FileChooser fileChooser)`
  
          `fileChooser` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectUpdatePreview(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] : gid.gtk3.file_chooser.FileChooser)))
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
        gidInvokeCallbackExceptionHandler(e, "gid.gtk3.file_chooser.FileChooser.updatePreview");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("update-preview", closure, after);
  }
}

/// Fluent builder implementation template for [gid.gtk3.file_chooser.FileChooser]
interface FileChooserGidBuilderImpl(T)
{

  /** */
  T action(gid.gtk3.types.FileChooserAction propval) nothrow;

  /**
      Set `createFolders` property.
      Params:
        propval = Whether a file chooser not in [gid.gtk4.types.FileChooserAction.Open] mode
          will offer the user to create new folders.
      Returns: Builder instance for fluent chaining
  */
  T createFolders(bool propval) nothrow;

  /**
      Set `doOverwriteConfirmation` property.
      Params:
        propval = Whether a file chooser in [gid.gtk4.types.FileChooserAction.Save] mode
          will present an overwrite confirmation dialog if the user
          selects a file name that already exists.
      Returns: Builder instance for fluent chaining
  */
  T doOverwriteConfirmation(bool propval) nothrow;

  /** */
  T extraWidget(gid.gtk3.widget.Widget propval) nothrow;

  /** */
  T filter(gid.gtk3.file_filter.FileFilter propval) nothrow;

  /** */
  T localOnly(bool propval) nothrow;

  /** */
  T previewWidget(gid.gtk3.widget.Widget propval) nothrow;

  /** */
  T previewWidgetActive(bool propval) nothrow;

  /** */
  T selectMultiple(bool propval) nothrow;

  /** */
  T showHidden(bool propval) nothrow;

  /** */
  T usePreviewLabel(bool propval) nothrow;
}
