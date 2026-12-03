/// Global functions for gtk4layershell1 library
module gid.gtk4layershell1.global;

import gid.core.utils;
import gid.gdk4.monitor;
import gid.gobject2.object;
import gid.gtk4.window;
import gid.gtk4layershell1.c.functions;
import gid.gtk4layershell1.c.types;
import gid.gtk4layershell1.types;


/**
    When auto exclusive zone is enabled, exclusive zone is automatically set to the
    size of the window + relevant margin. To disable auto exclusive zone, just set the
    exclusive zone to 0 or any other fixed value.
    
    NOTE: you can control the auto exclusive zone by changing the margin on the non-anchored
    edge. This behavior is specific to gtk4-layer-shell and not part of the underlying protocol

    Params:
      window = A layer surface.
*/
void autoExclusiveZoneEnable(gid.gtk4.window.Window window) nothrow
{
  gtk_layer_auto_exclusive_zone_enable(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
}

/** */
bool autoExclusiveZoneIsEnabled(gid.gtk4.window.Window window) nothrow
{
  bool _retval;
  _retval = cast(bool)gtk_layer_auto_exclusive_zone_is_enabled(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  return _retval;
}

/** */
bool getAnchor(gid.gtk4.window.Window window, gid.gtk4layershell1.types.Edge edge) nothrow
{
  bool _retval;
  _retval = cast(bool)gtk_layer_get_anchor(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, edge);
  return _retval;
}

/** */
int getExclusiveZone(gid.gtk4.window.Window window) nothrow
{
  int _retval;
  _retval = gtk_layer_get_exclusive_zone(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  return _retval;
}

/** */
gid.gtk4layershell1.types.KeyboardMode getKeyboardMode(gid.gtk4.window.Window window) nothrow
{
  GtkLayerShellKeyboardMode _cretval;
  _cretval = gtk_layer_get_keyboard_mode(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  gid.gtk4layershell1.types.KeyboardMode _retval = cast(gid.gtk4layershell1.types.KeyboardMode)_cretval;
  return _retval;
}

/** */
gid.gtk4layershell1.types.Layer getLayer(gid.gtk4.window.Window window) nothrow
{
  GtkLayerShellLayer _cretval;
  _cretval = gtk_layer_get_layer(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  gid.gtk4layershell1.types.Layer _retval = cast(gid.gtk4layershell1.types.Layer)_cretval;
  return _retval;
}

/** */
uint getMajorVersion() nothrow
{
  uint _retval;
  _retval = gtk_layer_get_major_version();
  return _retval;
}

/** */
int getMargin(gid.gtk4.window.Window window, gid.gtk4layershell1.types.Edge edge) nothrow
{
  int _retval;
  _retval = gtk_layer_get_margin(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, edge);
  return _retval;
}

/** */
uint getMicroVersion() nothrow
{
  uint _retval;
  _retval = gtk_layer_get_micro_version();
  return _retval;
}

/** */
uint getMinorVersion() nothrow
{
  uint _retval;
  _retval = gtk_layer_get_minor_version();
  return _retval;
}

/**
    NOTE: To get which monitor the surface is actually on, use
    [gid.gdk4.display.Display.getMonitorAtSurface].

    Params:
      window = A layer surface.
    Returns: the monitor this surface will/has requested to be on.
*/
gid.gdk4.monitor.MonitorWrap getMonitor(gid.gtk4.window.Window window) nothrow
{
  GdkMonitor* _cretval;
  _cretval = gtk_layer_get_monitor(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid.gdk4.monitor.MonitorWrap)(cast(GdkMonitor*)_cretval, No.Take);
  return _retval;
}

/**
    NOTE: this function does not return ownership of the string. Do not free the returned string.
    Future calls into the library may invalidate the returned string.

    Params:
      window = A layer surface.
    Returns: a reference to the namespace property. If namespace is unset, returns the
      default namespace("gtk4-layer-shell"). Never returns null.
*/
string getNamespace(gid.gtk4.window.Window window) nothrow
{
  const(char)* _cretval;
  _cretval = gtk_layer_get_namespace(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  string _retval = (cast(const(char)*)_cretval).fromCString!(No.Free);
  return _retval;
}

/**
    May block for a Wayland roundtrip the first time it's called.
    Returns: version of the zwlr_layer_shell_v1 protocol supported by the
      compositor or 0 if the protocol is not supported.
*/
uint getProtocolVersion() nothrow
{
  uint _retval;
  _retval = gtk_layer_get_protocol_version();
  return _retval;
}

/** */
bool getRespectClose(gid.gtk4.window.Window window) nothrow
{
  bool _retval;
  _retval = cast(bool)gtk_layer_get_respect_close(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  return _retval;
}

/** */
void* getZwlrLayerSurfaceV1(gid.gtk4.window.Window window) nothrow
{
  auto _retval = gtk_layer_get_zwlr_layer_surface_v1(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  return _retval;
}

/**
    Set the window up to be a layer surface once it is mapped. this must be called before
    the window is realized.

    Params:
      window = A #GtkWindow to be turned into a layer surface.
*/
void initForWindow(gid.gtk4.window.Window window) nothrow
{
  gtk_layer_init_for_window(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
}

/** */
bool isLayerWindow(gid.gtk4.window.Window window) nothrow
{
  bool _retval;
  _retval = cast(bool)gtk_layer_is_layer_window(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null);
  return _retval;
}

/**
    May block for a Wayland roundtrip the first time it's called.
    Returns: true if the platform is Wayland and Wayland compositor supports the
      zwlr_layer_shell_v1 protocol.
*/
bool isSupported() nothrow
{
  bool _retval;
  _retval = cast(bool)gtk_layer_is_supported();
  return _retval;
}

/**
    Set whether window should be anchored to edge.
    - If two perpendicular edges are anchored, the surface with be anchored to that corner
    - If two opposite edges are anchored, the window will be stretched across the screen in that direction
    
    Default is false for each #GtkLayerShellEdge

    Params:
      window = A layer surface.
      edge = A #GtkLayerShellEdge this layer surface may be anchored to.
      anchorToEdge = Whether or not to anchor this layer surface to edge.
*/
void setAnchor(gid.gtk4.window.Window window, gid.gtk4layershell1.types.Edge edge, bool anchorToEdge) nothrow
{
  gtk_layer_set_anchor(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, edge, anchorToEdge);
}

/**
    Has no effect unless the surface is anchored to an edge. Requests that the compositor
    does not place other surfaces within the given exclusive zone of the anchored edge.
    For example, a panel can request to not be covered by maximized windows. See
    wlr-layer-shell-unstable-v1.xml for details.
    
    Default is 0

    Params:
      window = A layer surface.
      exclusiveZone = The size of the exclusive zone.
*/
void setExclusiveZone(gid.gtk4.window.Window window, int exclusiveZone) nothrow
{
  gtk_layer_set_exclusive_zone(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, exclusiveZone);
}

/**
    Sets if/when window should receive keyboard events from the compositor, see
    GtkLayerShellKeyboardMode for details. To control mouse/touch interactivity use input regions,
    see [#61](https://github.com/wmww/gtk4-layer-shell/issues/61) for details.
    
    Default is [gid.gtk4layershell1.types.KeyboardMode.None]

    Params:
      window = A layer surface.
      mode = The type of keyboard interactivity requested.
*/
void setKeyboardMode(gid.gtk4.window.Window window, gid.gtk4layershell1.types.KeyboardMode mode) nothrow
{
  gtk_layer_set_keyboard_mode(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, mode);
}

/**
    Set the "layer" on which the surface appears(controls if it is over top of or below other surfaces). The layer may
    be changed on-the-fly in the current version of the layer shell protocol, but on compositors that only support an
    older version the window is remapped so the change can take effect.
    
    Default is [gid.gtk4layershell1.types.Layer.Top]

    Params:
      window = A layer surface.
      layer = The layer on which this surface appears.
*/
void setLayer(gid.gtk4.window.Window window, gid.gtk4layershell1.types.Layer layer) nothrow
{
  gtk_layer_set_layer(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, layer);
}

/**
    Set the margin for a specific edge of a window. Effects both surface's distance from
    the edge and its exclusive zone size(if auto exclusive zone enabled).
    
    Default is 0 for each #GtkLayerShellEdge

    Params:
      window = A layer surface.
      edge = The #GtkLayerShellEdge for which to set the margin.
      marginSize = The margin for edge to be set.
*/
void setMargin(gid.gtk4.window.Window window, gid.gtk4layershell1.types.Edge edge, int marginSize) nothrow
{
  gtk_layer_set_margin(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, edge, marginSize);
}

/**
    Set the output for the window to be placed on, or null to let the compositor choose.
    If the window is currently mapped, it will get remapped so the change can take effect.
    
    Default is null

    Params:
      window = A layer surface.
      monitor = The output this layer surface will be placed on (null to let the compositor decide).
*/
void setMonitor(gid.gtk4.window.Window window, gid.gdk4.monitor.MonitorWrap monitor = null) nothrow
{
  gtk_layer_set_monitor(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, monitor ? cast(GdkMonitor*)monitor._cPtr(No.Dup) : null);
}

/**
    Set the "namespace" of the surface.
    
    No one is quite sure what this is for, but it probably should be something generic
    ("panel", "osk", etc). The name_space string is copied, and caller maintains
    ownership of original. If the window is currently mapped, it will get remapped so
    the change can take effect.
    
    Default is "gtk4-layer-shell" (which will be used if set to null)

    Params:
      window = A layer surface.
      nameSpace = The namespace of this layer surface.
*/
void setNamespace(gid.gtk4.window.Window window, string nameSpace = null) nothrow
{
  const(char)* _nameSpace = nameSpace.toCString!(No.Malloc, Yes.Nullable);
  gtk_layer_set_namespace(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, _nameSpace);
}

/**
    Compositors may send the `zwlr_layer_surface_v1.closed` event in some cases (such as
    when an output is destroyed). Prior to v1.3 this always triggered a GTK `close-request`
    signal, which would destroy the window if not intercepted by application code. In v1.3+
    this behavior is disabled by default, and can be turned back on by calling this
    function with true. To handle the `.closed` event without destroying your window
    turn respect_close on and connect a `close-request` listener that returns true.

    Params:
      window = A layer surface.
      respectClose = If to forward the .closed event to GTK.
*/
void setRespectClose(gid.gtk4.window.Window window, bool respectClose) nothrow
{
  gtk_layer_set_respect_close(window ? cast(GtkWindow*)window._cPtr(No.Dup) : null, respectClose);
}
