/// C functions for gtk4layershell1 library
module gid.gtk4layershell1.c.functions;

public import gid.core.basictypes;
import gid.core.loader;
import gid.gtk4layershell1.c.types;
static import gid.gtk4layershell1.c._gidlib_Gtk4LayerShell;
public import gid.gtk4.c.types;

private immutable LIBS = ["gtk4-layer-shell_0"];

private __gshared immutable(bool)* _gidLibMarker = &gid.gtk4layershell1.c._gidlib_Gtk4LayerShell.gidLibLinked;

// global
private alias c_gtk_layer_auto_exclusive_zone_enableFn = extern(C) void function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_auto_exclusive_zone_enableFn c_gtk_layer_auto_exclusive_zone_enable; ///
private alias c_gtk_layer_auto_exclusive_zone_is_enabledFn = extern(C) gboolean function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_auto_exclusive_zone_is_enabledFn c_gtk_layer_auto_exclusive_zone_is_enabled; ///
private alias c_gtk_layer_get_anchorFn = extern(C) gboolean function(GtkWindow* window, GtkLayerShellEdge edge) nothrow;
__gshared c_gtk_layer_get_anchorFn c_gtk_layer_get_anchor; ///
private alias c_gtk_layer_get_exclusive_zoneFn = extern(C) int function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_get_exclusive_zoneFn c_gtk_layer_get_exclusive_zone; ///
private alias c_gtk_layer_get_keyboard_modeFn = extern(C) GtkLayerShellKeyboardMode function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_get_keyboard_modeFn c_gtk_layer_get_keyboard_mode; ///
private alias c_gtk_layer_get_layerFn = extern(C) GtkLayerShellLayer function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_get_layerFn c_gtk_layer_get_layer; ///
private alias c_gtk_layer_get_major_versionFn = extern(C) uint function() nothrow;
__gshared c_gtk_layer_get_major_versionFn c_gtk_layer_get_major_version; ///
private alias c_gtk_layer_get_marginFn = extern(C) int function(GtkWindow* window, GtkLayerShellEdge edge) nothrow;
__gshared c_gtk_layer_get_marginFn c_gtk_layer_get_margin; ///
private alias c_gtk_layer_get_micro_versionFn = extern(C) uint function() nothrow;
__gshared c_gtk_layer_get_micro_versionFn c_gtk_layer_get_micro_version; ///
private alias c_gtk_layer_get_minor_versionFn = extern(C) uint function() nothrow;
__gshared c_gtk_layer_get_minor_versionFn c_gtk_layer_get_minor_version; ///
private alias c_gtk_layer_get_monitorFn = extern(C) GdkMonitor* function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_get_monitorFn c_gtk_layer_get_monitor; ///
private alias c_gtk_layer_get_namespaceFn = extern(C) const(char)* function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_get_namespaceFn c_gtk_layer_get_namespace; ///
private alias c_gtk_layer_get_protocol_versionFn = extern(C) uint function() nothrow;
__gshared c_gtk_layer_get_protocol_versionFn c_gtk_layer_get_protocol_version; ///
private alias c_gtk_layer_get_respect_closeFn = extern(C) gboolean function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_get_respect_closeFn c_gtk_layer_get_respect_close; ///
private alias c_gtk_layer_get_zwlr_layer_surface_v1Fn = extern(C) void* function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_get_zwlr_layer_surface_v1Fn c_gtk_layer_get_zwlr_layer_surface_v1; ///
private alias c_gtk_layer_init_for_windowFn = extern(C) void function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_init_for_windowFn c_gtk_layer_init_for_window; ///
private alias c_gtk_layer_is_layer_windowFn = extern(C) gboolean function(GtkWindow* window) nothrow;
__gshared c_gtk_layer_is_layer_windowFn c_gtk_layer_is_layer_window; ///
private alias c_gtk_layer_is_supportedFn = extern(C) gboolean function() nothrow;
__gshared c_gtk_layer_is_supportedFn c_gtk_layer_is_supported; ///
private alias c_gtk_layer_set_anchorFn = extern(C) void function(GtkWindow* window, GtkLayerShellEdge edge, gboolean anchorToEdge) nothrow;
__gshared c_gtk_layer_set_anchorFn c_gtk_layer_set_anchor; ///
private alias c_gtk_layer_set_exclusive_zoneFn = extern(C) void function(GtkWindow* window, int exclusiveZone) nothrow;
__gshared c_gtk_layer_set_exclusive_zoneFn c_gtk_layer_set_exclusive_zone; ///
private alias c_gtk_layer_set_keyboard_modeFn = extern(C) void function(GtkWindow* window, GtkLayerShellKeyboardMode mode) nothrow;
__gshared c_gtk_layer_set_keyboard_modeFn c_gtk_layer_set_keyboard_mode; ///
private alias c_gtk_layer_set_layerFn = extern(C) void function(GtkWindow* window, GtkLayerShellLayer layer) nothrow;
__gshared c_gtk_layer_set_layerFn c_gtk_layer_set_layer; ///
private alias c_gtk_layer_set_marginFn = extern(C) void function(GtkWindow* window, GtkLayerShellEdge edge, int marginSize) nothrow;
__gshared c_gtk_layer_set_marginFn c_gtk_layer_set_margin; ///
private alias c_gtk_layer_set_monitorFn = extern(C) void function(GtkWindow* window, GdkMonitor* monitor) nothrow;
__gshared c_gtk_layer_set_monitorFn c_gtk_layer_set_monitor; ///
private alias c_gtk_layer_set_namespaceFn = extern(C) void function(GtkWindow* window, const(char)* nameSpace) nothrow;
__gshared c_gtk_layer_set_namespaceFn c_gtk_layer_set_namespace; ///
private alias c_gtk_layer_set_respect_closeFn = extern(C) void function(GtkWindow* window, gboolean respectClose) nothrow;
__gshared c_gtk_layer_set_respect_closeFn c_gtk_layer_set_respect_close; ///

// global

/** */
alias gtk_layer_auto_exclusive_zone_enable = c_gtk_layer_auto_exclusive_zone_enable;

/** */
alias gtk_layer_auto_exclusive_zone_is_enabled = c_gtk_layer_auto_exclusive_zone_is_enabled;

/** */
alias gtk_layer_get_anchor = c_gtk_layer_get_anchor;

/** */
alias gtk_layer_get_exclusive_zone = c_gtk_layer_get_exclusive_zone;

/** */
alias gtk_layer_get_keyboard_mode = c_gtk_layer_get_keyboard_mode;

/** */
alias gtk_layer_get_layer = c_gtk_layer_get_layer;

/** */
alias gtk_layer_get_major_version = c_gtk_layer_get_major_version;

/** */
alias gtk_layer_get_margin = c_gtk_layer_get_margin;

/** */
alias gtk_layer_get_micro_version = c_gtk_layer_get_micro_version;

/** */
alias gtk_layer_get_minor_version = c_gtk_layer_get_minor_version;

/** */
alias gtk_layer_get_monitor = c_gtk_layer_get_monitor;

/** */
alias gtk_layer_get_namespace = c_gtk_layer_get_namespace;

/** */
alias gtk_layer_get_protocol_version = c_gtk_layer_get_protocol_version;

/** */
alias gtk_layer_get_respect_close = c_gtk_layer_get_respect_close;

/** */
alias gtk_layer_get_zwlr_layer_surface_v1 = c_gtk_layer_get_zwlr_layer_surface_v1;

/** */
alias gtk_layer_init_for_window = c_gtk_layer_init_for_window;

/** */
alias gtk_layer_is_layer_window = c_gtk_layer_is_layer_window;

/** */
alias gtk_layer_is_supported = c_gtk_layer_is_supported;

/** */
alias gtk_layer_set_anchor = c_gtk_layer_set_anchor;

/** */
alias gtk_layer_set_exclusive_zone = c_gtk_layer_set_exclusive_zone;

/** */
alias gtk_layer_set_keyboard_mode = c_gtk_layer_set_keyboard_mode;

/** */
alias gtk_layer_set_layer = c_gtk_layer_set_layer;

/** */
alias gtk_layer_set_margin = c_gtk_layer_set_margin;

/** */
alias gtk_layer_set_monitor = c_gtk_layer_set_monitor;

/** */
alias gtk_layer_set_namespace = c_gtk_layer_set_namespace;

/** */
alias gtk_layer_set_respect_close = c_gtk_layer_set_respect_close;

shared static this()
{
  auto libs = gidResolveLibs(LIBS, "gid.gtk4layershell1", "Gtk4LayerShell");

  // global
  gidLink(cast(void**)&gtk_layer_auto_exclusive_zone_enable, "gtk_layer_auto_exclusive_zone_enable", libs);
  gidLink(cast(void**)&gtk_layer_auto_exclusive_zone_is_enabled, "gtk_layer_auto_exclusive_zone_is_enabled", libs);
  gidLink(cast(void**)&gtk_layer_get_anchor, "gtk_layer_get_anchor", libs);
  gidLink(cast(void**)&gtk_layer_get_exclusive_zone, "gtk_layer_get_exclusive_zone", libs);
  gidLink(cast(void**)&gtk_layer_get_keyboard_mode, "gtk_layer_get_keyboard_mode", libs);
  gidLink(cast(void**)&gtk_layer_get_layer, "gtk_layer_get_layer", libs);
  gidLink(cast(void**)&gtk_layer_get_major_version, "gtk_layer_get_major_version", libs);
  gidLink(cast(void**)&gtk_layer_get_margin, "gtk_layer_get_margin", libs);
  gidLink(cast(void**)&gtk_layer_get_micro_version, "gtk_layer_get_micro_version", libs);
  gidLink(cast(void**)&gtk_layer_get_minor_version, "gtk_layer_get_minor_version", libs);
  gidLink(cast(void**)&gtk_layer_get_monitor, "gtk_layer_get_monitor", libs);
  gidLink(cast(void**)&gtk_layer_get_namespace, "gtk_layer_get_namespace", libs);
  gidLink(cast(void**)&gtk_layer_get_protocol_version, "gtk_layer_get_protocol_version", libs);
  gidLink(cast(void**)&gtk_layer_get_respect_close, "gtk_layer_get_respect_close", libs);
  gidLink(cast(void**)&gtk_layer_get_zwlr_layer_surface_v1, "gtk_layer_get_zwlr_layer_surface_v1", libs);
  gidLink(cast(void**)&gtk_layer_init_for_window, "gtk_layer_init_for_window", libs);
  gidLink(cast(void**)&gtk_layer_is_layer_window, "gtk_layer_is_layer_window", libs);
  gidLink(cast(void**)&gtk_layer_is_supported, "gtk_layer_is_supported", libs);
  gidLink(cast(void**)&gtk_layer_set_anchor, "gtk_layer_set_anchor", libs);
  gidLink(cast(void**)&gtk_layer_set_exclusive_zone, "gtk_layer_set_exclusive_zone", libs);
  gidLink(cast(void**)&gtk_layer_set_keyboard_mode, "gtk_layer_set_keyboard_mode", libs);
  gidLink(cast(void**)&gtk_layer_set_layer, "gtk_layer_set_layer", libs);
  gidLink(cast(void**)&gtk_layer_set_margin, "gtk_layer_set_margin", libs);
  gidLink(cast(void**)&gtk_layer_set_monitor, "gtk_layer_set_monitor", libs);
  gidLink(cast(void**)&gtk_layer_set_namespace, "gtk_layer_set_namespace", libs);
  gidLink(cast(void**)&gtk_layer_set_respect_close, "gtk_layer_set_respect_close", libs);
}
