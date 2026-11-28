/// Module for [Toplevel] interface
module gid.gdk4.toplevel;

public import gid.core.basictypes;
public import gid.gdk4.toplevel_iface_proxy;
import gid.core.utils;
import gid.gdk4.c.functions;
import gid.gdk4.c.types;
import gid.gdk4.device;
import gid.gdk4.event;
import gid.gdk4.surface;
import gid.gdk4.texture;
import gid.gdk4.toplevel_layout;
import gid.gdk4.toplevel_size;
import gid.gdk4.types;
import gid.gobject2.dclosure;
import gid.gobject2.gid_builder;
import gid.gobject2.object;

/**
    A freestanding toplevel surface.
    
    The [gid.gdk4.toplevel.Toplevel] interface provides useful APIs for interacting with
    the windowing system, such as controlling maximization and size of the
    surface, setting icons and transient parents for dialogs.
*/
@gidGir("Toplevel", "ToplevelInterface")
interface Toplevel : GidWrap
{

  /** */
  static GType _getGType() nothrow
  {
    import gid.core.loader : gidSymbolNotFound;
    return cast(void function())gdk_toplevel_get_type != &gidSymbolNotFound ? gdk_toplevel_get_type() : cast(GType)0;
  }

  /**
      Get `capabilities` property.
      Returns: The capabilities that are available for this toplevel.
  */
  @property gid.gdk4.types.ToplevelCapabilities capabilities() nothrow;

  /**
      Get `decorated` property.
      Returns: Whether the window manager should add decorations.
  */
  @property bool decorated() nothrow;

  /**
      Set `decorated` property.
      Params:
        propval = Whether the window manager should add decorations.
  */
  @property void decorated(bool propval) nothrow;

  /**
      Get `deletable` property.
      Returns: Whether the window manager should allow to close the surface.
  */
  @property bool deletable() nothrow;

  /**
      Set `deletable` property.
      Params:
        propval = Whether the window manager should allow to close the surface.
  */
  @property void deletable(bool propval) nothrow;

  /**
      Get `fullscreenMode` property.
      Returns: The fullscreen mode of the surface.
  */
  @property gid.gdk4.types.FullscreenMode fullscreenMode() nothrow;

  /**
      Set `fullscreenMode` property.
      Params:
        propval = The fullscreen mode of the surface.
  */
  @property void fullscreenMode(gid.gdk4.types.FullscreenMode propval) nothrow;

  /**
      Get `gravity` property.
      Returns: The gravity to use when resizing a surface programmatically.
        
        Gravity describes which point of the surface we want to keep
        fixed (meaning that the surface will grow in the opposite direction).
        For example, a gravity of [gid.gdk4.types.Gravity.NorthEast] means that we
        want to fix top right corner of the surface.
        
        This property is just a hint that may affect the result when negotiating
        toplevel sizes with the windowing system. It does not affect interactive
        resizes started with [gid.gdk4.toplevel.Toplevel.beginResize].
  */
  @property gid.gdk4.types.Gravity gravity() nothrow;

  /**
      Set `gravity` property.
      Params:
        propval = The gravity to use when resizing a surface programmatically.
          
          Gravity describes which point of the surface we want to keep
          fixed (meaning that the surface will grow in the opposite direction).
          For example, a gravity of [gid.gdk4.types.Gravity.NorthEast] means that we
          want to fix top right corner of the surface.
          
          This property is just a hint that may affect the result when negotiating
          toplevel sizes with the windowing system. It does not affect interactive
          resizes started with [gid.gdk4.toplevel.Toplevel.beginResize].
  */
  @property void gravity(gid.gdk4.types.Gravity propval) nothrow;

  /**
      Get `iconList` property.
      Returns: A list of textures to use as icon.
  */
  @property void* iconList() nothrow;

  /**
      Set `iconList` property.
      Params:
        propval = A list of textures to use as icon.
  */
  @property void iconList(void* propval) nothrow;

  /**
      Get `modal` property.
      Returns: Whether the surface is modal.
  */
  @property bool modal() nothrow;

  /**
      Set `modal` property.
      Params:
        propval = Whether the surface is modal.
  */
  @property void modal(bool propval) nothrow;

  /**
      Get `shortcutsInhibited` property.
      Returns: Whether the surface should inhibit keyboard shortcuts.
  */
  @property bool shortcutsInhibited() nothrow;

  /**
      Get `startupId` property.
      Returns: The startup ID of the surface.
        
        See [gid.gdk4.app_launch_context.AppLaunchContext] for more information about
        startup feedback.
  */
  @property string startupId() nothrow;

  /**
      Set `startupId` property.
      Params:
        propval = The startup ID of the surface.
          
          See [gid.gdk4.app_launch_context.AppLaunchContext] for more information about
          startup feedback.
  */
  @property void startupId(string propval) nothrow;

  /**
      Get `state` property.
      Returns: The state of the toplevel.
  */
  @property gid.gdk4.types.ToplevelState state() nothrow;

  /**
      Get `title` property.
      Returns: The title of the surface.
  */
  @property string title() nothrow;

  /**
      Set `title` property.
      Params:
        propval = The title of the surface.
  */
  @property void title(string propval) nothrow;

  /**
      Get `transientFor` property.
      Returns: The transient parent of the surface.
  */
  @property gid.gdk4.surface.Surface transientFor() nothrow;

  /**
      Set `transientFor` property.
      Params:
        propval = The transient parent of the surface.
  */
  @property void transientFor(gid.gdk4.surface.Surface propval) nothrow;

  /// GObject properties of this interface (used by DigSubclass)
  alias _gidIfaceProperties = imported!"std.meta".AliasSeq!(
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("capabilities", "capabilities", gid.gdk4.types.ToplevelCapabilities, true, false, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("decorated", "decorated", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("deletable", "deletable", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("fullscreen-mode", "fullscreenMode", gid.gdk4.types.FullscreenMode, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("gravity", "gravity", gid.gdk4.types.Gravity, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("icon-list", "iconList", void*, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("modal", "modal", bool, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("shortcuts-inhibited", "shortcutsInhibited", bool, true, false, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("startup-id", "startupId", string, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("state", "state", gid.gdk4.types.ToplevelState, true, false, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("title", "title", string, true, true, false),
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("transient-for", "transientFor", gid.gdk4.surface.Surface, true, true, false)
  );

  /**
      Begins an interactive move operation.
      
      You might use this function to implement draggable titlebars.
  
      Params:
        device = the device used for the operation
        button = the button being used to drag, or 0 for a keyboard-initiated drag
        x = surface X coordinate of mouse click that began the drag
        y = surface Y coordinate of mouse click that began the drag
        timestamp = timestamp of mouse click that began the drag (use
            [gid.gdk4.event.Event.getTime])
  */
  void beginMove(gid.gdk4.device.Device device, int button, double x, double y, uint timestamp);

  /**
      Begins an interactive resize operation.
      
      You might use this function to implement a “window resize grip.”
  
      Params:
        edge = the edge or corner from which the drag is started
        device = the device used for the operation
        button = the button being used to drag, or 0 for a keyboard-initiated drag
        x = surface X coordinate of mouse click that began the drag
        y = surface Y coordinate of mouse click that began the drag
        timestamp = timestamp of mouse click that began the drag (use
            [gid.gdk4.event.Event.getTime])
  */
  void beginResize(gid.gdk4.types.SurfaceEdge edge, gid.gdk4.device.Device device, int button, double x, double y, uint timestamp);

  /**
      Sets keyboard focus to surface.
      
      In most cases, [[gid.gtk4.window.Window.presentWithTime]](../gtk4/method.Window.present_with_time.html)
      should be used on a [GtkWindow](../gtk4/class.Window.html), rather than
      calling this function.
  
      Params:
        timestamp = timestamp of the event triggering the surface focus
  */
  void focus(uint timestamp);

  /**
      The capabilities that are available for this toplevel.
      Returns: the capabilities of the [gid.gdk4.toplevel.Toplevel].
  */
  gid.gdk4.types.ToplevelCapabilities getCapabilities();

  /**
      Returns the gravity that is used when changing the toplevel
      size programmatically.
      Returns: the gravity
  */
  gid.gdk4.types.Gravity getGravity();

  /**
      Gets the bitwise or of the currently active surface state flags,
      from the [gid.gdk4.types.ToplevelState] enumeration.
      Returns: surface state bitfield
  */
  gid.gdk4.types.ToplevelState getState();

  /**
      Requests that the toplevel inhibit the system shortcuts.
      
      This is asking the desktop environment/windowing system to let all
      keyboard events reach the surface, as long as it is focused, instead
      of triggering system actions.
      
      If granted, the rerouting remains active until the default shortcuts
      processing is restored with [gid.gdk4.toplevel.Toplevel.restoreSystemShortcuts],
      or the request is revoked by the desktop environment, windowing system
      or the user.
      
      A typical use case for this API is remote desktop or virtual machine
      viewers which need to inhibit the default system keyboard shortcuts
      so that the remote session or virtual host gets those instead of the
      local environment.
      
      The windowing system or desktop environment may ask the user to grant
      or deny the request or even choose to ignore the request entirely.
      
      The caller can be notified whenever the request is granted or revoked
      by listening to the [gid.gdk4.toplevel.Toplevel.shortcutsInhibited] property.
  
      Params:
        event = the [gid.gdk4.event.Event] that is triggering the inhibit
            request, or null if none is available
  */
  void inhibitSystemShortcuts(gid.gdk4.event.Event event = null);

  /**
      Asks to lower the toplevel below other windows.
      
      The windowing system may choose to ignore the request.
      Returns: true if the surface was lowered
  */
  bool lower();

  /**
      Asks to minimize the toplevel.
      
      The windowing system may choose to ignore the request.
      Returns: true if the surface was minimized
  */
  bool minimize();

  /**
      Present toplevel after having processed the [gid.gdk4.toplevel_layout.ToplevelLayout] rules.
      
      If the toplevel was previously not showing, it will be showed,
      otherwise it will change layout according to layout.
      
      GDK may emit the [gid.gdk4.toplevel.Toplevel.computeSize] signal to let
      the user of this toplevel compute the preferred size of the toplevel
      surface.
      
      Presenting is asynchronous and the specified layout parameters are not
      guaranteed to be respected.
  
      Params:
        layout = the [gid.gdk4.toplevel_layout.ToplevelLayout] object used to layout
  */
  void present(gid.gdk4.toplevel_layout.ToplevelLayout layout);

  /**
      Restore default system keyboard shortcuts which were previously
      inhibited.
      
      This undoes the effect of [gid.gdk4.toplevel.Toplevel.inhibitSystemShortcuts].
  */
  void restoreSystemShortcuts();

  /**
      Sets the toplevel to be decorated.
      
      Setting decorated to false hints the desktop environment
      that the surface has its own, client-side decorations and
      does not need to have window decorations added.
  
      Params:
        decorated = true to request decorations
  */
  void setDecorated(bool decorated);

  /**
      Sets the toplevel to be deletable.
      
      Setting deletable to true hints the desktop environment
      that it should offer the user a way to close the surface.
  
      Params:
        deletable = true to request a delete button
  */
  void setDeletable(bool deletable);

  /**
      Sets the gravity that is used when changing the toplevel
      size programmatically.
  
      Params:
        gravity = the new gravity
  */
  void setGravity(gid.gdk4.types.Gravity gravity);

  /**
      Sets a list of icons for the surface.
      
      One of these will be used to represent the surface in iconic form.
      The icon may be shown in window lists or task bars. Which icon
      size is shown depends on the window manager. The window manager
      can scale the icon but setting several size icons can give better
      image quality.
      
      Note that some platforms don't support surface icons.
  
      Params:
        surfaces = A list of textures to use as icon, of different sizes
  */
  void setIconList(gid.gdk4.texture.Texture[] surfaces);

  /**
      Sets the toplevel to be modal.
      
      The application can use this hint to tell the
      window manager that a certain surface has modal
      behaviour. The window manager can use this information
      to handle modal surfaces in a special way.
      
      You should only use this on surfaces for which you have
      previously called [gid.gdk4.toplevel.Toplevel.setTransientFor].
  
      Params:
        modal = true if the surface is modal, false otherwise.
  */
  void setModal(bool modal);

  /**
      Sets the startup notification ID.
      
      When using GTK, typically you should use
      [[gid.gtk4.window.Window.setStartupId]](../gtk4/method.Window.set_startup_id.html)
      instead of this low-level function.
  
      Params:
        startupId = a string with startup-notification identifier
  */
  void setStartupId(string startupId);

  /**
      Sets the title of a toplevel surface.
      
      The title maybe be displayed in the titlebar,
      in lists of windows, etc.
  
      Params:
        title = title of surface
  */
  void setTitle(string title);

  /**
      Sets a transient-for parent.
      
      Indicates to the window manager that surface is a transient
      dialog associated with the application surface parent. This
      allows the window manager to do things like center surface
      on parent and keep surface above parent.
      
      See [[gid.gtk4.window.Window.setTransientFor]](../gtk4/method.Window.set_transient_for.html)
      if you’re using [GtkWindow](../gtk4/class.Window.html).
  
      Params:
        parent = another toplevel [gid.gdk4.surface.Surface]
  */
  void setTransientFor(gid.gdk4.surface.Surface parent);

  /**
      Asks the windowing system to show the window menu.
      
      The window menu is the menu shown when right-clicking the titlebar
      on traditional windows managed by the window manager. This is useful
      for windows using client-side decorations, activating it with a
      right-click on the window decorations.
  
      Params:
        event = a [gid.gdk4.event.Event] to show the menu for
      Returns: true if the window menu was shown and false otherwise.
  */
  bool showWindowMenu(gid.gdk4.event.Event event);

  /**
      Returns whether the desktop environment supports
      tiled window states.
      Returns: true if the desktop environment supports tiled window states
  */
  bool supportsEdgeConstraints();

  /**
      Performs a title bar gesture.
  
      Params:
        gesture = a [gid.gdk4.types.TitlebarGesture]
      Returns: whether the gesture was performed
  */
  bool titlebarGesture(gid.gdk4.types.TitlebarGesture gesture);

  /**
      Connect to `ComputeSize` signal.
  
      Emitted when the size for the surface needs to be computed, when
        it is present.
        
        This signal will normally be emitted during or after a call to
        [gid.gdk4.toplevel.Toplevel.present], depending on the configuration
        received by the windowing system. It may also be emitted at any
        other point in time, in response to the windowing system
        spontaneously changing the configuration of the toplevel surface.
        
        It is the responsibility of the toplevel user to handle this signal
        and compute the desired size of the toplevel, given the information
        passed via the [gid.gdk4.toplevel_size.ToplevelSize] object. Failing to do so
        will result in an arbitrary size being used as a result.
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(gid.gdk4.toplevel_size.ToplevelSize size, gid.gdk4.toplevel.Toplevel toplevel)`
  
          `size` a [gid.gdk4.toplevel_size.ToplevelSize] (optional)
  
          `toplevel` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectComputeSize(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] == gid.gdk4.toplevel_size.ToplevelSize)))
  && (Parameters!T.length < 2 || (ParameterStorageClassTuple!T[1] == ParameterStorageClass.none && is(Parameters!T[1] : gid.gdk4.toplevel.Toplevel)))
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
        gidInvokeCallbackExceptionHandler(e, "gid.gdk4.toplevel.Toplevel.computeSize");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return (cast(gid.gobject2.object.ObjectWrap)this).connectSignalClosure("compute-size", closure, after);
  }
}

/// Fluent builder implementation template for [gid.gdk4.toplevel.Toplevel]
interface ToplevelGidBuilderImpl(T)
{

  /**
      Set `decorated` property.
      Params:
        propval = Whether the window manager should add decorations.
      Returns: Builder instance for fluent chaining
  */
  T decorated(bool propval) nothrow;

  /**
      Set `deletable` property.
      Params:
        propval = Whether the window manager should allow to close the surface.
      Returns: Builder instance for fluent chaining
  */
  T deletable(bool propval) nothrow;

  /**
      Set `fullscreenMode` property.
      Params:
        propval = The fullscreen mode of the surface.
      Returns: Builder instance for fluent chaining
  */
  T fullscreenMode(gid.gdk4.types.FullscreenMode propval) nothrow;

  /**
      Set `gravity` property.
      Params:
        propval = The gravity to use when resizing a surface programmatically.
          
          Gravity describes which point of the surface we want to keep
          fixed (meaning that the surface will grow in the opposite direction).
          For example, a gravity of [gid.gdk4.types.Gravity.NorthEast] means that we
          want to fix top right corner of the surface.
          
          This property is just a hint that may affect the result when negotiating
          toplevel sizes with the windowing system. It does not affect interactive
          resizes started with [gid.gdk4.toplevel.Toplevel.beginResize].
      Returns: Builder instance for fluent chaining
  */
  T gravity(gid.gdk4.types.Gravity propval) nothrow;

  /**
      Set `iconList` property.
      Params:
        propval = A list of textures to use as icon.
      Returns: Builder instance for fluent chaining
  */
  T iconList(void* propval) nothrow;

  /**
      Set `modal` property.
      Params:
        propval = Whether the surface is modal.
      Returns: Builder instance for fluent chaining
  */
  T modal(bool propval) nothrow;

  /**
      Set `startupId` property.
      Params:
        propval = The startup ID of the surface.
          
          See [gid.gdk4.app_launch_context.AppLaunchContext] for more information about
          startup feedback.
      Returns: Builder instance for fluent chaining
  */
  T startupId(string propval) nothrow;

  /**
      Set `title` property.
      Params:
        propval = The title of the surface.
      Returns: Builder instance for fluent chaining
  */
  T title(string propval) nothrow;

  /**
      Set `transientFor` property.
      Params:
        propval = The transient parent of the surface.
      Returns: Builder instance for fluent chaining
  */
  T transientFor(gid.gdk4.surface.Surface propval) nothrow;
}
