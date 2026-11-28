/// Module for [DebugController] interface
module gid.gio2.debug_controller;

public import gid.core.basictypes;
public import gid.gio2.debug_controller_iface_proxy;
import gid.core.utils;
import gid.gio2.c.functions;
import gid.gio2.c.types;
import gid.gio2.initable;
import gid.gio2.types;
import gid.gobject2.gid_builder;

/**
    [gid.gio2.debug_controller.DebugController] is an interface to expose control of debugging features and
    debug output.
    
    It is implemented on Linux using [gid.gio2.debug_controller_dbus.DebugControllerDBus], which
    exposes a D-Bus interface to allow authenticated peers to control debug
    features in this process.
    
    Whether debug output is enabled is exposed as
    [gid.gio2.debug_controller.DebugController.debugEnabled]. This controls
    `func@GLib.log_set_debug_enabled` by default. Application code may
    connect to the [gid.gobject2.object.ObjectWrap.notify] signal for it
    to control other parts of its debug infrastructure as necessary.
    
    If your application or service is using the default GLib log writer function,
    creating one of the built-in implementations of [gid.gio2.debug_controller.DebugController] should be
    all that’s needed to dynamically enable or disable debug output.
*/
@gidGir("DebugController", "DebugControllerInterface")
interface DebugController : gid.gio2.initable.Initable
{

  /** */
  static GType _getGType() nothrow
  {
    import gid.core.loader : gidSymbolNotFound;
    return cast(void function())g_debug_controller_get_type != &gidSymbolNotFound ? g_debug_controller_get_type() : cast(GType)0;
  }

  /**
      Get `debugEnabled` property.
      Returns: true if debug output should be exposed (for example by forwarding it to
        the journal), false otherwise.
  */
  @property bool debugEnabled() nothrow;

  /**
      Set `debugEnabled` property.
      Params:
        propval = true if debug output should be exposed (for example by forwarding it to
          the journal), false otherwise.
  */
  @property void debugEnabled(bool propval) nothrow;

  /// GObject properties of this interface (used by DigSubclass)
  alias _gidIfaceProperties = imported!"std.meta".AliasSeq!(
  imported!"gid.gobject2.dig_property"._GidIfaceProp!("debug-enabled", "debugEnabled", bool, true, true, false)
  );

  /**
      Get the value of #GDebugController:debug-enabled.
      Returns: true if debug output should be exposed, false otherwise
  */
  bool getDebugEnabled();

  /**
      Set the value of #GDebugController:debug-enabled.
  
      Params:
        debugEnabled = true if debug output should be exposed, false otherwise
  */
  void setDebugEnabled(bool debugEnabled);
}

/// Fluent builder implementation template for [gid.gio2.debug_controller.DebugController]
interface DebugControllerGidBuilderImpl(T) : gid.gio2.initable.InitableGidBuilderImpl!T
{

  /**
      Set `debugEnabled` property.
      Params:
        propval = true if debug output should be exposed (for example by forwarding it to
          the journal), false otherwise.
      Returns: Builder instance for fluent chaining
  */
  T debugEnabled(bool propval) nothrow;
}
