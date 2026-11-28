/// Module for [RecentChooser] interface
module gid.gtk3.recent_chooser;

public import gid.core.basictypes;
public import gid.gtk3.recent_chooser_iface_proxy;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.dclosure;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid.gtk3.c.functions;
import gid.gtk3.c.types;
import gid.gtk3.recent_filter;
import gid.gtk3.recent_info;
import gid.gtk3.recent_manager;
import gid.gtk3.types;

/**
    #GtkRecentChooser is an interface that can be implemented by widgets
    displaying the list of recently used files.  In GTK+, the main objects
    that implement this interface are #GtkRecentChooserWidget,
    #GtkRecentChooserDialog and #GtkRecentChooserMenu.
    
    Recently used files are supported since GTK+ 2.10.
*/
@gidGir("RecentChooser", "RecentChooserIface")
interface RecentChooser : GidWrap
{

  /** */
  static GType _getGType() nothrow
  {
    import gid.core.loader : gidSymbolNotFound;
    return cast(void function())gtk_recent_chooser_get_type != &gidSymbolNotFound ? gtk_recent_chooser_get_type() : cast(GType)0;
  }

  /**
      Get `filter` property.
      Returns: The #GtkRecentFilter object to be used when displaying
        the recently used resources.
  */
  @property gid.gtk3.recent_filter.RecentFilter filter() nothrow;

  /**
      Set `filter` property.
      Params:
        propval = The #GtkRecentFilter object to be used when displaying
          the recently used resources.
  */
  @property void filter(gid.gtk3.recent_filter.RecentFilter propval) nothrow;

  /**
      Get `limit` property.
      Returns: The maximum number of recently used resources to be displayed,
        or -1 to display all items.
  */
  @property int limit() nothrow;

  /**
      Set `limit` property.
      Params:
        propval = The maximum number of recently used resources to be displayed,
          or -1 to display all items.
  */
  @property void limit(int propval) nothrow;

  /**
      Get `localOnly` property.
      Returns: Whether this #GtkRecentChooser should display only local (file:)
        resources.
  */
  @property bool localOnly() nothrow;

  /**
      Set `localOnly` property.
      Params:
        propval = Whether this #GtkRecentChooser should display only local (file:)
          resources.
  */
  @property void localOnly(bool propval) nothrow;

  /**
      Get `selectMultiple` property.
      Returns: Allow the user to select multiple resources.
  */
  @property bool selectMultiple() nothrow;

  /**
      Set `selectMultiple` property.
      Params:
        propval = Allow the user to select multiple resources.
  */
  @property void selectMultiple(bool propval) nothrow;

  /**
      Get `showIcons` property.
      Returns: Whether this #GtkRecentChooser should display an icon near the item.
  */
  @property bool showIcons() nothrow;

  /**
      Set `showIcons` property.
      Params:
        propval = Whether this #GtkRecentChooser should display an icon near the item.
  */
  @property void showIcons(bool propval) nothrow;

  /**
      Get `showNotFound` property.
      Returns: Whether this #GtkRecentChooser should display the recently used resources
        even if not present anymore. Setting this to false will perform a
        potentially expensive check on every local resource (every remote
        resource will always be displayed).
  */
  @property bool showNotFound() nothrow;

  /**
      Set `showNotFound` property.
      Params:
        propval = Whether this #GtkRecentChooser should display the recently used resources
          even if not present anymore. Setting this to false will perform a
          potentially expensive check on every local resource (every remote
          resource will always be displayed).
  */
  @property void showNotFound(bool propval) nothrow;

  /** */
  @property bool showPrivate() nothrow;

  /** */
  @property void showPrivate(bool propval) nothrow;

  /**
      Get `showTips` property.
      Returns: Whether this #GtkRecentChooser should display a tooltip containing the
        full path of the recently used resources.
  */
  @property bool showTips() nothrow;

  /**
      Set `showTips` property.
      Params:
        propval = Whether this #GtkRecentChooser should display a tooltip containing the
          full path of the recently used resources.
  */
  @property void showTips(bool propval) nothrow;

  /**
      Get `sortType` property.
      Returns: Sorting order to be used when displaying the recently used resources.
  */
  @property gid.gtk3.types.RecentSortType sortType() nothrow;

  /**
      Set `sortType` property.
      Params:
        propval = Sorting order to be used when displaying the recently used resources.
  */
  @property void sortType(gid.gtk3.types.RecentSortType propval) nothrow;

  /// GObject properties of this interface (used by DigSubclass)
  alias _gidIfaceProperties = imported!"std.meta".AliasSeq!(
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("filter", "filter", gid.gtk3.recent_filter.RecentFilter, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("limit", "limit", int, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("local-only", "localOnly", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("recent-manager", "recentManager", gid.gtk3.recent_manager.RecentManager, false, true, true),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("select-multiple", "selectMultiple", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("show-icons", "showIcons", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("show-not-found", "showNotFound", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("show-private", "showPrivate", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("show-tips", "showTips", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("sort-type", "sortType", gid.gtk3.types.RecentSortType, true, true, false)
  );














  /**
      Adds filter to the list of #GtkRecentFilter objects held by chooser.
      
      If no previous filter objects were defined, this function will call
      [gid.gtk3.recent_chooser.RecentChooser.setFilter].
  
      Params:
        filter = a #GtkRecentFilter
  */
  void addFilter(gid.gtk3.recent_filter.RecentFilter filter);

  /**
      Gets the #GtkRecentInfo currently selected by chooser.
      Returns: a #GtkRecentInfo.  Use [gid.gtk4.recent_info.RecentInfo.unref] when
          when you have finished using it.
  */
  gid.gtk3.recent_info.RecentInfo getCurrentItem();

  /**
      Gets the URI currently selected by chooser.
      Returns: a newly allocated string holding a URI.
  */
  string getCurrentUri();

  /**
      Gets the #GtkRecentFilter object currently used by chooser to affect
      the display of the recently used resources.
      Returns: a #GtkRecentFilter object.
  */
  gid.gtk3.recent_filter.RecentFilter getFilter();

  /**
      Gets the list of recently used resources in form of #GtkRecentInfo objects.
      
      The return value of this function is affected by the “sort-type” and
      “limit” properties of chooser.
      Returns: A newly allocated
          list of #GtkRecentInfo objects.  You should
          use [gid.gtk4.recent_info.RecentInfo.unref] on every item of the list, and then free
          the list itself using [gid.glib2.list.List.free].
  */
  gid.gtk3.recent_info.RecentInfo[] getItems();

  /**
      Gets the number of items returned by [gid.gtk3.recent_chooser.RecentChooser.getItems]
      and [gid.gtk3.recent_chooser.RecentChooser.getUris].
      Returns: A positive integer, or -1 meaning that all items are
          returned.
  */
  int getLimit();

  /**
      Gets whether only local resources should be shown in the recently used
      resources selector.  See [gid.gtk3.recent_chooser.RecentChooser.setLocalOnly]
      Returns: true if only local resources should be shown.
  */
  bool getLocalOnly();

  /**
      Gets whether chooser can select multiple items.
      Returns: true if chooser can select more than one item.
  */
  bool getSelectMultiple();

  /**
      Retrieves whether chooser should show an icon near the resource.
      Returns: true if the icons should be displayed, false otherwise.
  */
  bool getShowIcons();

  /**
      Retrieves whether chooser should show the recently used resources that
      were not found.
      Returns: true if the resources not found should be displayed, and
          false otheriwse.
  */
  bool getShowNotFound();

  /**
      Returns whether chooser should display recently used resources
      registered as private.
      Returns: true if the recent chooser should show private items,
          false otherwise.
  */
  bool getShowPrivate();

  /**
      Gets whether chooser should display tooltips containing the full path
      of a recently user resource.
      Returns: true if the recent chooser should show tooltips,
          false otherwise.
  */
  bool getShowTips();

  /**
      Gets the value set by [gid.gtk3.recent_chooser.RecentChooser.setSortType].
      Returns: the sorting order of the chooser.
  */
  gid.gtk3.types.RecentSortType getSortType();

  /**
      Gets the URI of the recently used resources.
      
      The return value of this function is affected by the “sort-type” and “limit”
      properties of chooser.
      
      Since the returned array is null terminated, length may be null.
      Returns: A newly allocated, null-terminated array of strings. Use
            [gid.glib2.global.strfreev] to free it.
  */
  string[] getUris();

  /**
      Gets the #GtkRecentFilter objects held by chooser.
      Returns: A singly linked list
          of #GtkRecentFilter objects.  You
          should just free the returned list using [gid.glib2.slist.SList.free].
  */
  gid.gtk3.recent_filter.RecentFilter[] listFilters();

  /**
      Removes filter from the list of #GtkRecentFilter objects held by chooser.
  
      Params:
        filter = a #GtkRecentFilter
  */
  void removeFilter(gid.gtk3.recent_filter.RecentFilter filter);

  /**
      Selects all the items inside chooser, if the chooser supports
      multiple selection.
  */
  void selectAll();

  /**
      Selects uri inside chooser.
  
      Params:
        uri = a URI
      Returns: true if uri was found.
      Throws: [ErrorWrap]
  */
  bool selectUri(string uri);

  /**
      Sets uri as the current URI for chooser.
  
      Params:
        uri = a URI
      Returns: true if the URI was found.
      Throws: [ErrorWrap]
  */
  bool setCurrentUri(string uri);

  /**
      Sets filter as the current #GtkRecentFilter object used by chooser
      to affect the displayed recently used resources.
  
      Params:
        filter = a #GtkRecentFilter
  */
  void setFilter(gid.gtk3.recent_filter.RecentFilter filter = null);

  /**
      Sets the number of items that should be returned by
      [gid.gtk3.recent_chooser.RecentChooser.getItems] and [gid.gtk3.recent_chooser.RecentChooser.getUris].
  
      Params:
        limit = a positive integer, or -1 for all items
  */
  void setLimit(int limit);

  /**
      Sets whether only local resources, that is resources using the file:// URI
      scheme, should be shown in the recently used resources selector.  If
      local_only is true (the default) then the shown resources are guaranteed
      to be accessible through the operating system native file system.
  
      Params:
        localOnly = true if only local files can be shown
  */
  void setLocalOnly(bool localOnly);

  /**
      Sets whether chooser can select multiple items.
  
      Params:
        selectMultiple = true if chooser can select more than one item
  */
  void setSelectMultiple(bool selectMultiple);

  /**
      Sets whether chooser should show an icon near the resource when
      displaying it.
  
      Params:
        showIcons = whether to show an icon near the resource
  */
  void setShowIcons(bool showIcons);

  /**
      Sets whether chooser should display the recently used resources that
      it didn’t find.  This only applies to local resources.
  
      Params:
        showNotFound = whether to show the local items we didn’t find
  */
  void setShowNotFound(bool showNotFound);

  /**
      Whether to show recently used resources marked registered as private.
  
      Params:
        showPrivate = true to show private items, false otherwise
  */
  void setShowPrivate(bool showPrivate);

  /**
      Sets whether to show a tooltips containing the full path of each
      recently used resource in a #GtkRecentChooser widget.
  
      Params:
        showTips = true if tooltips should be shown
  */
  void setShowTips(bool showTips);

  /**
      Sets the comparison function used when sorting to be sort_func.  If
      the chooser has the sort type set to #GTK_RECENT_SORT_CUSTOM then
      the chooser will sort using this function.
      
      To the comparison function will be passed two #GtkRecentInfo structs and
      sort_data;  sort_func should return a positive integer if the first
      item comes before the second, zero if the two items are equal and
      a negative integer if the first item comes after the second.
  
      Params:
        sortFunc = the comparison function
  */
  void setSortFunc(gid.gtk3.types.RecentSortFunc sortFunc);

  /**
      Changes the sorting order of the recently used resources list displayed by
      chooser.
  
      Params:
        sortType = sort order that the chooser should use
  */
  void setSortType(gid.gtk3.types.RecentSortType sortType);

  /**
      Unselects all the items inside chooser.
  */
  void unselectAll();

  /**
      Unselects uri inside chooser.
  
      Params:
        uri = a URI
  */
  void unselectUri(string uri);

  /**
      Connect to `ItemActivated` signal.
  
      This signal is emitted when the user "activates" a recent item
        in the recent chooser.  This can happen by double-clicking on an item
        in the recently used resources list, or by pressing
        `Enter`.
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(gid.gtk3.recent_chooser.RecentChooser recentChooser)`
  
          `recentChooser` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectItemActivated(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] : gid.gtk3.recent_chooser.RecentChooser)))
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
        gidInvokeCallbackExceptionHandler(e, "gid.gtk3.recent_chooser.RecentChooser.itemActivated");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("item-activated", closure, after);
  }

  /**
      Connect to `SelectionChanged` signal.
  
      This signal is emitted when there is a change in the set of
        selected recently used resources.  This can happen when a user
        modifies the selection with the mouse or the keyboard, or when
        explicitly calling functions to change the selection.
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(gid.gtk3.recent_chooser.RecentChooser recentChooser)`
  
          `recentChooser` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectSelectionChanged(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] : gid.gtk3.recent_chooser.RecentChooser)))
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
        gidInvokeCallbackExceptionHandler(e, "gid.gtk3.recent_chooser.RecentChooser.selectionChanged");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("selection-changed", closure, after);
  }
}

/// Fluent builder implementation template for [gid.gtk3.recent_chooser.RecentChooser]
interface RecentChooserGidBuilderImpl(T)
{

  /**
      Set `filter` property.
      Params:
        propval = The #GtkRecentFilter object to be used when displaying
          the recently used resources.
      Returns: Builder instance for fluent chaining
  */
  T filter(gid.gtk3.recent_filter.RecentFilter propval) nothrow;

  /**
      Set `limit` property.
      Params:
        propval = The maximum number of recently used resources to be displayed,
          or -1 to display all items.
      Returns: Builder instance for fluent chaining
  */
  T limit(int propval) nothrow;

  /**
      Set `localOnly` property.
      Params:
        propval = Whether this #GtkRecentChooser should display only local (file:)
          resources.
      Returns: Builder instance for fluent chaining
  */
  T localOnly(bool propval) nothrow;

  /**
      Set `recentManager` property.
      Params:
        propval = The #GtkRecentManager instance used by the #GtkRecentChooser to
          display the list of recently used resources.
      Returns: Builder instance for fluent chaining
  */
  T recentManager(gid.gtk3.recent_manager.RecentManager propval) nothrow;

  /**
      Set `selectMultiple` property.
      Params:
        propval = Allow the user to select multiple resources.
      Returns: Builder instance for fluent chaining
  */
  T selectMultiple(bool propval) nothrow;

  /**
      Set `showIcons` property.
      Params:
        propval = Whether this #GtkRecentChooser should display an icon near the item.
      Returns: Builder instance for fluent chaining
  */
  T showIcons(bool propval) nothrow;

  /**
      Set `showNotFound` property.
      Params:
        propval = Whether this #GtkRecentChooser should display the recently used resources
          even if not present anymore. Setting this to false will perform a
          potentially expensive check on every local resource (every remote
          resource will always be displayed).
      Returns: Builder instance for fluent chaining
  */
  T showNotFound(bool propval) nothrow;

  /** */
  T showPrivate(bool propval) nothrow;

  /**
      Set `showTips` property.
      Params:
        propval = Whether this #GtkRecentChooser should display a tooltip containing the
          full path of the recently used resources.
      Returns: Builder instance for fluent chaining
  */
  T showTips(bool propval) nothrow;

  /**
      Set `sortType` property.
      Params:
        propval = Sorting order to be used when displaying the recently used resources.
      Returns: Builder instance for fluent chaining
  */
  T sortType(gid.gtk3.types.RecentSortType propval) nothrow;
}
