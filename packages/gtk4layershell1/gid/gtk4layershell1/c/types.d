/// C types for gtk4layershell1 library
module gid.gtk4layershell1.c.types;

public import gid.core.basictypes;
public import gid.gtk4.c.types;

/// GIR namespace of the binding (used to export D-defined GObject types to GIR)
enum string _gidGirNamespace = "Gtk4LayerShell";

/// GIR namespace version of the binding
enum string _gidGirVersion = "1.0";

/// C headers of the binding library (included by the C headers of D libraries using its types)
enum string[] _gidGirCIncludes = ["gtk4-layer-shell.h"];

/** */
@gidGir("Edge")
enum GtkLayerShellEdge
{
  /**
      The left edge of the screen.
  */
  Left = 0,

  /**
      The right edge of the screen.
  */
  Right = 1,

  /**
      The top edge of the screen.
  */
  Top = 2,

  /**
      The bottom edge of the screen.
  */
  Bottom = 3,

  /**
      Should not be used except to get the number of entries. (NOTE: may change in
      future releases as more entries are added)
  */
  EntryNumber = 4,
}

/** */
@gidGir("KeyboardMode")
enum GtkLayerShellKeyboardMode
{
  /**
      This window should not receive keyboard events.
  */
  None = 0,

  /**
      This window should have exclusive focus if it is on the top or overlay layer.
  */
  Exclusive = 1,

  /**
      The user should be able to focus and unfocues this window in an implementation
      defined way. Not supported for protocol version < 4.
  */
  OnDemand = 2,

  /**
      Should not be used except to get the number of entries. (NOTE: may change in
      future releases as more entries are added)
  */
  EntryNumber = 3,
}

/** */
@gidGir("Layer")
enum GtkLayerShellLayer
{
  /**
      The background layer.
  */
  Background = 0,

  /**
      The bottom layer.
  */
  Bottom = 1,

  /**
      The top layer.
  */
  Top = 2,

  /**
      The overlay layer.
  */
  Overlay = 3,

  /**
      Should not be used except to get the number of entries. (NOTE: may change in
      future releases as more entries are added)
  */
  EntryNumber = 4,
}

