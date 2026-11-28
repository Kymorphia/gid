/// Module for [NetworkMonitor] interface mixin
module gid.gio2.network_monitor_mixin;

public import gid.core.basictypes;
public import gid.gio2.network_monitor;
public import gid.gio2.network_monitor_iface_proxy;
public import gid.core.utils;
public import gid.gio2.async_result;
public import gid.gio2.c.functions;
public import gid.gio2.c.types;
public import gid.gio2.cancellable;
public import gid.gio2.socket_connectable;
public import gid.gio2.types;
public import gid.glib2.error;
public import gid.gobject2.c.functions;
public import gid.gobject2.c.types;
public import gid.gobject2.dclosure;
public import gid.gobject2.gid_builder;
public import gid.gobject2.object;

/**
    [gid.gio2.network_monitor.NetworkMonitor] provides an easy-to-use cross-platform API
    for monitoring network connectivity. On Linux, the available
    implementations are based on the kernel's netlink interface and
    on NetworkManager.
    
    There is also an implementation for use inside Flatpak sandboxes.
*/
template NetworkMonitorT()
{
  static import gid.core.basictypes;
  static import gid.gio2.network_monitor;
  static import gid.gio2.network_monitor_iface_proxy;
  static import gid.gobject2.object;
  static import gid.core.utils;
  static import gid.gio2.async_result;
  static import gid.gio2.c.functions;
  static import gid.gio2.c.types;
  static import gid.gio2.cancellable;
  static import gid.gio2.socket_connectable;
  static import gid.gio2.types;
  static import gid.glib2.error;
  static import gid.gobject2.c.functions;
  static import gid.gobject2.c.types;
  static import gid.gobject2.dclosure;
  static import gid.gobject2.gid_builder;

  /**
      Get `connectivity` property.
      Returns: More detailed information about the host's network connectivity.
        See [gid.gio2.network_monitor.NetworkMonitor.getConnectivity] and
        #GNetworkConnectivity for more details.
  */
  @(gid.gobject2.object._gidGenerated) @property gid.gio2.types.NetworkConnectivity connectivity() nothrow
  {
    return getConnectivity();
  }

  /**
      Get `networkAvailable` property.
      Returns: Whether the network is considered available. That is, whether the
        system has a default route for at least one of IPv4 or IPv6.
        
        Real-world networks are of course much more complicated than
        this; the machine may be connected to a wifi hotspot that
        requires payment before allowing traffic through, or may be
        connected to a functioning router that has lost its own upstream
        connectivity. Some hosts might only be accessible when a VPN is
        active. Other hosts might only be accessible when the VPN is
        not active. Thus, it is best to use [gid.gio2.network_monitor.NetworkMonitor.canReach]
        or [gid.gio2.network_monitor.NetworkMonitor.canReachAsync] to test for reachability
        on a host-by-host basis. (On the other hand, when the property is
        false, the application can reasonably expect that no remote
        hosts at all are reachable, and should indicate this to the user
        in its UI.)
        
        See also #GNetworkMonitor::network-changed.
  */
  @(gid.gobject2.object._gidGenerated) @property bool networkAvailable() nothrow
  {
    return getNetworkAvailable();
  }

  /**
      Get `networkMetered` property.
      Returns: Whether the network is considered metered.
        
        That is, whether the
        system has traffic flowing through the default connection that is
        subject to limitations set by service providers. For example, traffic
        might be billed by the amount of data transmitted, or there might be a
        quota on the amount of traffic per month. This is typical with tethered
        connections (3G and 4G) and in such situations, bandwidth intensive
        applications may wish to avoid network activity where possible if it will
        cost the user money or use up their limited quota. Anything more than a
        few hundreds of kilobytes of data usage per hour should be avoided without
        asking permission from the user.
        
        If more information is required about specific devices then the
        system network management API should be used instead (for example,
        NetworkManager or ConnMan).
        
        If this information is not available then no networks will be
        marked as metered.
        
        See also #GNetworkMonitor:network-available.
  */
  @(gid.gobject2.object._gidGenerated) @property bool networkMetered() nothrow
  {
    return getNetworkMetered();
  }


  /**
      Attempts to determine whether or not the host pointed to by
      connectable can be reached, without actually trying to connect to
      it.
      
      This may return true even when #GNetworkMonitor:network-available
      is false, if, for example, monitor can determine that
      connectable refers to a host on a local network.
      
      If monitor believes that an attempt to connect to connectable
      will succeed, it will return true. Otherwise, it will return
      false and set error to an appropriate error (such as
      [gid.gio2.types.IOErrorEnum.HostUnreachable]).
      
      Note that although this does not attempt to connect to
      connectable, it may still block for a brief period of time (eg,
      trying to do multicast DNS on the local network), so if you do not
      want to block, you should use [gid.gio2.network_monitor.NetworkMonitor.canReachAsync].
  
      Params:
        connectable = a #GSocketConnectable
        cancellable = a #GCancellable, or null
      Returns: true if connectable is reachable, false if not.
      Throws: [ErrorWrap]
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncCanReach`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected bool vfuncCanReach(gid.gio2.socket_connectable.SocketConnectable connectable, gid.gio2.cancellable.Cancellable cancellable = null)
  {
    auto _klass = cast(GNetworkMonitorInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gio2.network_monitor.NetworkMonitor._getGType);
    if (!_klass || !_klass.canReach)
      return typeof(return).init;

    bool _retval;
    GError *_err;
    _retval = cast(bool)_klass.canReach(cast(GNetworkMonitor*)this._cPtr, connectable ? cast(GSocketConnectable*)(cast(gid.gobject2.object.ObjectWrap)connectable)._cPtr(No.Dup) : null, cancellable ? cast(GCancellable*)cancellable._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Asynchronously attempts to determine whether or not the host
      pointed to by connectable can be reached, without actually
      trying to connect to it.
      
      For more details, see [gid.gio2.network_monitor.NetworkMonitor.canReach].
      
      When the operation is finished, callback will be called.
      You can then call [gid.gio2.network_monitor.NetworkMonitor.canReachFinish]
      to get the result of the operation.
  
      Params:
        connectable = a #GSocketConnectable
        cancellable = a #GCancellable, or null
        callback = a #GAsyncReadyCallback
              to call when the request is satisfied
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncCanReachAsync`
      to chain up from an override.
      Overriding it from D is not supported (parameter 'callback' of kind 'Callback' is not supported).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncCanReachAsync(gid.gio2.socket_connectable.SocketConnectable connectable, gid.gio2.cancellable.Cancellable cancellable = null, gid.gio2.types.AsyncReadyCallback callback = null)
  {
    auto _klass = cast(GNetworkMonitorInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gio2.network_monitor.NetworkMonitor._getGType);
    if (!_klass || !_klass.canReachAsync)
      return;

    extern(C) void _callbackCallback(GObject* sourceObject, GAsyncResult* res, void* data) nothrow
    {
      gidAttachThread();
      ptrThawGC(data);
      auto _dlg = cast(gid.gio2.types.AsyncReadyCallback*)data;

      try
      {
        (*_dlg)(gid.gobject2.object.ObjectWrap._getDObject!(gid.gobject2.object.ObjectWrap)(cast(void*)sourceObject, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid.gio2.async_result.AsyncResult)(cast(void*)res, No.Take));
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid.gio2.types.AsyncReadyCallback");
      }
    }
    auto _callbackCB = callback ? &_callbackCallback : null;
    auto _callback = callback ? freezeDelegate(cast(void*)&callback) : null;
    _klass.canReachAsync(cast(GNetworkMonitor*)this._cPtr, connectable ? cast(GSocketConnectable*)(cast(gid.gobject2.object.ObjectWrap)connectable)._cPtr(No.Dup) : null, cancellable ? cast(GCancellable*)cancellable._cPtr(No.Dup) : null, _callbackCB, _callback);
  }

  /**
      Finishes an async network connectivity test.
      See [gid.gio2.network_monitor.NetworkMonitor.canReachAsync].
  
      Params:
        result = a #GAsyncResult
      Returns: true if network is reachable, false if not.
      Throws: [ErrorWrap]
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncCanReachFinish`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected bool vfuncCanReachFinish(gid.gio2.async_result.AsyncResult result)
  {
    auto _klass = cast(GNetworkMonitorInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gio2.network_monitor.NetworkMonitor._getGType);
    if (!_klass || !_klass.canReachFinish)
      return typeof(return).init;

    bool _retval;
    GError *_err;
    _retval = cast(bool)_klass.canReachFinish(cast(GNetworkMonitor*)this._cPtr, result ? cast(GAsyncResult*)(cast(gid.gobject2.object.ObjectWrap)result)._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      the virtual function pointer for the
       GNetworkMonitor::network-changed signal.
  
      Params:
        networkAvailable = 
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncNetworkChanged`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncNetworkChanged(bool networkAvailable)
  {
    auto _klass = cast(GNetworkMonitorInterface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gio2.network_monitor.NetworkMonitor._getGType);
    if (!_klass || !_klass.networkChanged)
      return;

    _klass.networkChanged(cast(GNetworkMonitor*)this._cPtr, networkAvailable);
  }

  /**
      Attempts to determine whether or not the host pointed to by
      connectable can be reached, without actually trying to connect to
      it.
      
      This may return true even when #GNetworkMonitor:network-available
      is false, if, for example, monitor can determine that
      connectable refers to a host on a local network.
      
      If monitor believes that an attempt to connect to connectable
      will succeed, it will return true. Otherwise, it will return
      false and set error to an appropriate error (such as
      [gid.gio2.types.IOErrorEnum.HostUnreachable]).
      
      Note that although this does not attempt to connect to
      connectable, it may still block for a brief period of time (eg,
      trying to do multicast DNS on the local network), so if you do not
      want to block, you should use [gid.gio2.network_monitor.NetworkMonitor.canReachAsync].
  
      Params:
        connectable = a #GSocketConnectable
        cancellable = a #GCancellable, or null
      Returns: true if connectable is reachable, false if not.
      Throws: [ErrorWrap]
  */
  override bool canReach(gid.gio2.socket_connectable.SocketConnectable connectable, gid.gio2.cancellable.Cancellable cancellable = null)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)g_network_monitor_can_reach(cast(GNetworkMonitor*)this._cPtr, connectable ? cast(GSocketConnectable*)(cast(gid.gobject2.object.ObjectWrap)connectable)._cPtr(No.Dup) : null, cancellable ? cast(GCancellable*)cancellable._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Asynchronously attempts to determine whether or not the host
      pointed to by connectable can be reached, without actually
      trying to connect to it.
      
      For more details, see [gid.gio2.network_monitor.NetworkMonitor.canReach].
      
      When the operation is finished, callback will be called.
      You can then call [gid.gio2.network_monitor.NetworkMonitor.canReachFinish]
      to get the result of the operation.
  
      Params:
        connectable = a #GSocketConnectable
        cancellable = a #GCancellable, or null
        callback = a #GAsyncReadyCallback
              to call when the request is satisfied
  */
  override void canReachAsync(gid.gio2.socket_connectable.SocketConnectable connectable, gid.gio2.cancellable.Cancellable cancellable = null, gid.gio2.types.AsyncReadyCallback callback = null) nothrow
  {
    extern(C) void _callbackCallback(GObject* sourceObject, GAsyncResult* res, void* data) nothrow
    {
      gidAttachThread();
      ptrThawGC(data);
      auto _dlg = cast(gid.gio2.types.AsyncReadyCallback*)data;

      try
      {
        (*_dlg)(gid.gobject2.object.ObjectWrap._getDObject!(gid.gobject2.object.ObjectWrap)(cast(void*)sourceObject, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid.gio2.async_result.AsyncResult)(cast(void*)res, No.Take));
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid.gio2.types.AsyncReadyCallback");
      }
    }
    auto _callbackCB = callback ? &_callbackCallback : null;
    auto _callback = callback ? freezeDelegate(cast(void*)&callback) : null;
    g_network_monitor_can_reach_async(cast(GNetworkMonitor*)this._cPtr, connectable ? cast(GSocketConnectable*)(cast(gid.gobject2.object.ObjectWrap)connectable)._cPtr(No.Dup) : null, cancellable ? cast(GCancellable*)cancellable._cPtr(No.Dup) : null, _callbackCB, _callback);
  }

  /**
      Finishes an async network connectivity test.
      See [gid.gio2.network_monitor.NetworkMonitor.canReachAsync].
  
      Params:
        result = a #GAsyncResult
      Returns: true if network is reachable, false if not.
      Throws: [ErrorWrap]
  */
  override bool canReachFinish(gid.gio2.async_result.AsyncResult result)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)g_network_monitor_can_reach_finish(cast(GNetworkMonitor*)this._cPtr, result ? cast(GAsyncResult*)(cast(gid.gobject2.object.ObjectWrap)result)._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Gets a more detailed networking state than
      [gid.gio2.network_monitor.NetworkMonitor.getNetworkAvailable].
      
      If #GNetworkMonitor:network-available is false, then the
      connectivity state will be [gid.gio2.types.NetworkConnectivity.Local].
      
      If #GNetworkMonitor:network-available is true, then the
      connectivity state will be [gid.gio2.types.NetworkConnectivity.Full] (if there
      is full Internet connectivity), [gid.gio2.types.NetworkConnectivity.Limited] (if
      the host has a default route, but appears to be unable to actually
      reach the full Internet), or [gid.gio2.types.NetworkConnectivity.Portal] (if the
      host is trapped behind a "captive portal" that requires some sort
      of login or acknowledgement before allowing full Internet access).
      
      Note that in the case of [gid.gio2.types.NetworkConnectivity.Limited] and
      [gid.gio2.types.NetworkConnectivity.Portal], it is possible that some sites are
      reachable but others are not. In this case, applications can
      attempt to connect to remote servers, but should gracefully fall
      back to their "offline" behavior if the connection attempt fails.
      Returns: the network connectivity state
  */
  override gid.gio2.types.NetworkConnectivity getConnectivity() nothrow
  {
    GNetworkConnectivity _cretval;
    _cretval = g_network_monitor_get_connectivity(cast(GNetworkMonitor*)this._cPtr);
    gid.gio2.types.NetworkConnectivity _retval = cast(gid.gio2.types.NetworkConnectivity)_cretval;
    return _retval;
  }

  /**
      Checks if the network is available. "Available" here means that the
      system has a default route available for at least one of IPv4 or
      IPv6. It does not necessarily imply that the public Internet is
      reachable. See #GNetworkMonitor:network-available for more details.
      Returns: whether the network is available
  */
  override bool getNetworkAvailable() nothrow
  {
    bool _retval;
    _retval = cast(bool)g_network_monitor_get_network_available(cast(GNetworkMonitor*)this._cPtr);
    return _retval;
  }

  /**
      Checks if the network is metered.
      See #GNetworkMonitor:network-metered for more details.
      Returns: whether the connection is metered
  */
  override bool getNetworkMetered() nothrow
  {
    bool _retval;
    _retval = cast(bool)g_network_monitor_get_network_metered(cast(GNetworkMonitor*)this._cPtr);
    return _retval;
  }

  /**
      Connect to `NetworkChanged` signal.
  
      Emitted when the network configuration changes.
  
      Params:
        callback = signal callback delegate or function to connect
  
          `void callback(bool networkAvailable, gid.gio2.network_monitor.NetworkMonitor networkMonitor)`
  
          `networkAvailable` the current value of #GNetworkMonitor:network-available (optional)
  
          `networkMonitor` the instance the signal is connected to (optional)
  
        after = Yes.After to execute callback after default handler, No.After to execute before (default)
      Returns: Signal ID
  */
  gulong connectNetworkChanged(T)(T callback, Flag!"After" after = No.After) nothrow
  if (isCallable!T
  && is(ReturnType!T == void)
  && (Parameters!T.length < 1 || (ParameterStorageClassTuple!T[0] == ParameterStorageClass.none && is(Parameters!T[0] == bool)))
  && (Parameters!T.length < 2 || (ParameterStorageClassTuple!T[1] == ParameterStorageClass.none && is(Parameters!T[1] : gid.gio2.network_monitor.NetworkMonitor)))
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
        gidInvokeCallbackExceptionHandler(e, "gid.gio2.network_monitor.NetworkMonitor.networkChanged");
      }
    }

    auto closure = new DClosure(callback, &_cmarshal);
    return connectSignalClosure("network-changed", closure, after);
  }

  /// True if the D class T overrides any vfunc method of gid.gio2.network_monitor.NetworkMonitor (DiG)
  enum bool _ifaceVfuncsOverridden_gid_gio2_network_monitor_NetworkMonitor(T) = !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncCanReach", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncCanReachAsync", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncCanReachFinish", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncNetworkChanged", true)[0], gid.gobject2.object._gidIfaceVfunc);

  /**
      Install the C trampolines of the gid.gio2.network_monitor.NetworkMonitor vfunc methods which a D class overrides into the interface
      structure of its GType (DiG, see gid.gobject2.object.DigSubclass). Overriding a vfunc method which has no
      trampoline is a compile error.
      Params:
        T = D class
        iface = Interface structure of the GType registered for T
  */
  static void _installIfaceVfuncs_gid_gio2_network_monitor_NetworkMonitor(T)(void* iface) nothrow
  {
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncCanReach", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gio2_network_monitor_NetworkMonitor(iface, "can_reach");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncCanReachAsync", true)[0], gid.gobject2.object._gidIfaceVfunc))
      static assert(0, "Overriding gid.gio2.network_monitor.NetworkMonitor.vfuncCanReachAsync is not supported: parameter 'callback' of kind 'Callback' is not supported");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncCanReachFinish", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gio2_network_monitor_NetworkMonitor(iface, "can_reach_finish");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncNetworkChanged", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gio2_network_monitor_NetworkMonitor(iface, "network_changed");
  }

  private static void _installIfaceVfunc_gid_gio2_network_monitor_NetworkMonitor(void* iface, string vfunc) nothrow
  {
    auto _klass = cast(GNetworkMonitorInterface*)iface;

    switch (vfunc)
    {
      case "can_reach":
      {
        static extern(C) gboolean _vfuncCanReachTramp(GNetworkMonitor* monitor, GSocketConnectable* connectable, GCancellable* cancellable, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)monitor);
          if (!_obj)
          {
            auto _klass = cast(GNetworkMonitorInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)monitor), gid.gio2.network_monitor.NetworkMonitor._getGType);
            if (_klass && _klass.canReach)
              return (cast(typeof(&_vfuncCanReachTramp))_klass.canReach)(monitor, connectable, cancellable, _err);
            return typeof(return).init;
          }

          bool _dretval;

          try
          {
            _dretval = _obj.vfuncCanReach(gid.gobject2.object.ObjectWrap._getDObject!(gid.gio2.socket_connectable.SocketConnectable)(cast(void*)connectable, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid.gio2.cancellable.Cancellable)(cast(void*)cancellable, No.Take));
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = cast(gboolean)_dretval;

          return _retval;
        }

        _klass.canReach = cast(typeof(_klass.canReach))&_vfuncCanReachTramp;
        break;
      }
      case "can_reach_finish":
      {
        static extern(C) gboolean _vfuncCanReachFinishTramp(GNetworkMonitor* monitor, GAsyncResult* result, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)monitor);
          if (!_obj)
          {
            auto _klass = cast(GNetworkMonitorInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)monitor), gid.gio2.network_monitor.NetworkMonitor._getGType);
            if (_klass && _klass.canReachFinish)
              return (cast(typeof(&_vfuncCanReachFinishTramp))_klass.canReachFinish)(monitor, result, _err);
            return typeof(return).init;
          }

          bool _dretval;

          try
          {
            _dretval = _obj.vfuncCanReachFinish(gid.gobject2.object.ObjectWrap._getDObject!(gid.gio2.async_result.AsyncResult)(cast(void*)result, No.Take));
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = cast(gboolean)_dretval;

          return _retval;
        }

        _klass.canReachFinish = cast(typeof(_klass.canReachFinish))&_vfuncCanReachFinishTramp;
        break;
      }
      case "network_changed":
      {
        static extern(C) void _vfuncNetworkChangedTramp(GNetworkMonitor* monitor, gboolean networkAvailable) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)monitor);
          if (!_obj)
          {
            auto _klass = cast(GNetworkMonitorInterface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)monitor), gid.gio2.network_monitor.NetworkMonitor._getGType);
            if (_klass && _klass.networkChanged)
              return (cast(typeof(&_vfuncNetworkChangedTramp))_klass.networkChanged)(monitor, networkAvailable);
            return;
          }

          try
          {
            _obj.vfuncNetworkChanged(cast(bool)networkAvailable);
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gio2.network_monitor.NetworkMonitor.vfuncNetworkChanged");
          }
        }

        _klass.networkChanged = cast(typeof(_klass.networkChanged))&_vfuncNetworkChangedTramp;
        break;
      }
      default:
      break;
    }
  }
}

/// Fluent builder implementation template for [gid.gio2.network_monitor.NetworkMonitor]
template NetworkMonitorGidBuilderT()
{
  static import gid.core.basictypes;
  static import gid.gio2.network_monitor;
  static import gid.gio2.network_monitor_iface_proxy;
  static import gid.gobject2.object;
  static import gid.core.utils;
  static import gid.gio2.async_result;
  static import gid.gio2.c.functions;
  static import gid.gio2.c.types;
  static import gid.gio2.cancellable;
  static import gid.gio2.socket_connectable;
  static import gid.gio2.types;
  static import gid.glib2.error;
  static import gid.gobject2.c.functions;
  static import gid.gobject2.c.types;
  static import gid.gobject2.dclosure;
  static import gid.gobject2.gid_builder;
}
