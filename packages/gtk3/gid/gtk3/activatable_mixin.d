/// Module for [Activatable] interface mixin
module gid.gtk3.activatable_mixin;

public import gid.core.basictypes;
public import gid.gtk3.activatable;
public import gid.gtk3.activatable_iface_proxy;
public import gid.core.utils;
public import gid.gobject2.c.functions;
public import gid.gobject2.c.types;
public import gid.gobject2.gid_builder;
public import gid.gobject2.object;
public import gid.gtk3.action;
public import gid.gtk3.c.functions;
public import gid.gtk3.c.types;
public import gid.gtk3.types;

/**
    Activatable widgets can be connected to a #GtkAction and reflects
    the state of its action. A #GtkActivatable can also provide feedback
    through its action, as they are responsible for activating their
    related actions.
    
    # Implementing GtkActivatable
    
    When extending a class that is already #GtkActivatable; it is only
    necessary to implement the #GtkActivatable->sync_action_properties()
    and #GtkActivatable->update() methods and chain up to the parent
    implementation, however when introducing
    a new #GtkActivatable class; the #GtkActivatable:related-action and
    #GtkActivatable:use-action-appearance properties need to be handled by
    the implementor. Handling these properties is mostly a matter of installing
    the action pointer and boolean flag on your instance, and calling
    [gid.gtk3.activatable.Activatable.doSetRelatedAction] and
    [gid.gtk3.activatable.Activatable.syncActionProperties] at the appropriate times.
    
    ## A class fragment implementing #GtkActivatable
    
    ```c
    
    enum {
    ...
    
    PROP_ACTIVATABLE_RELATED_ACTION,
    PROP_ACTIVATABLE_USE_ACTION_APPEARANCE
    }
    
    struct _FooBarPrivate
    {
    
      ...
    
      GtkAction      *action;
      gboolean        use_action_appearance;
    };
    
    ...
    
    static void foo_bar_activatable_interface_init         (GtkActivatableIface  *iface);
    static void foo_bar_activatable_update                 (GtkActivatable       *activatable,
    						           GtkAction            *action,
    						           const gchar          *property_name);
    static void foo_bar_activatable_sync_action_properties (GtkActivatable       *activatable,
    						           GtkAction            *action);
    ...
    
    
    static void
    foo_bar_class_init (FooBarClass *klass)
    {
    
      ...
    
      g_object_class_override_property (gobject_class, PROP_ACTIVATABLE_RELATED_ACTION, "related-action");
      g_object_class_override_property (gobject_class, PROP_ACTIVATABLE_USE_ACTION_APPEARANCE, "use-action-appearance");
    
      ...
    }
    
    
    static void
    foo_bar_activatable_interface_init (GtkActivatableIface  *iface)
    {
      iface->update = foo_bar_activatable_update;
      iface->sync_action_properties = foo_bar_activatable_sync_action_properties;
    }
    
    ... Break the reference using gtk_activatable_do_set_related_action()...
    
    static void
    foo_bar_dispose (GObject *object)
    {
      FooBar *bar = FOO_BAR (object);
      FooBarPrivate *priv = FOO_BAR_GET_PRIVATE (bar);
    
      ...
    
      if (priv->action)
        {
          gtk_activatable_do_set_related_action (GTK_ACTIVATABLE (bar), NULL);
          priv->action = NULL;
        }
      G_OBJECT_CLASS (foo_bar_parent_class)->dispose (object);
    }
    
    ... Handle the “related-action” and “use-action-appearance” properties ...
    
    static void
    foo_bar_set_property (GObject         *object,
                          guint            prop_id,
                          const GValue    *value,
                          GParamSpec      *pspec)
    {
      FooBar *bar = FOO_BAR (object);
      FooBarPrivate *priv = FOO_BAR_GET_PRIVATE (bar);
    
      switch (prop_id)
        {
    
          ...
    
        case PROP_ACTIVATABLE_RELATED_ACTION:
          foo_bar_set_related_action (bar, g_value_get_object (value));
          break;
        case PROP_ACTIVATABLE_USE_ACTION_APPEARANCE:
          foo_bar_set_use_action_appearance (bar, g_value_get_boolean (value));
          break;
        default:
          G_OBJECT_WARN_INVALID_PROPERTY_ID (object, prop_id, pspec);
          break;
        }
    }
    
    static void
    foo_bar_get_property (GObject         *object,
                             guint            prop_id,
                             GValue          *value,
                             GParamSpec      *pspec)
    {
      FooBar *bar = FOO_BAR (object);
      FooBarPrivate *priv = FOO_BAR_GET_PRIVATE (bar);
    
      switch (prop_id)
        {
    
          ...
    
        case PROP_ACTIVATABLE_RELATED_ACTION:
          g_value_set_object (value, priv->action);
          break;
        case PROP_ACTIVATABLE_USE_ACTION_APPEARANCE:
          g_value_set_boolean (value, priv->use_action_appearance);
          break;
        default:
          G_OBJECT_WARN_INVALID_PROPERTY_ID (object, prop_id, pspec);
          break;
        }
    }
    
    
    static void
    foo_bar_set_use_action_appearance (FooBar   *bar,
    				   gboolean  use_appearance)
    {
      FooBarPrivate *priv = FOO_BAR_GET_PRIVATE (bar);
    
      if (priv->use_action_appearance != use_appearance)
        {
          priv->use_action_appearance = use_appearance;
          
          gtk_activatable_sync_action_properties (GTK_ACTIVATABLE (bar), priv->action);
        }
    }
    
    ... call gtk_activatable_do_set_related_action() and then assign the action pointer,
    no need to reference the action here since gtk_activatable_do_set_related_action() already
    holds a reference here for you...
    static void
    foo_bar_set_related_action (FooBar    *bar,
    			    GtkAction *action)
    {
      FooBarPrivate *priv = FOO_BAR_GET_PRIVATE (bar);
    
      if (priv->action == action)
        return;
    
      gtk_activatable_do_set_related_action (GTK_ACTIVATABLE (bar), action);
    
      priv->action = action;
    }
    
    ... Selectively reset and update activatable depending on the use-action-appearance property ...
    static void
    gtk_button_activatable_sync_action_properties (GtkActivatable       *activatable,
    		                                  GtkAction            *action)
    {
      GtkButtonPrivate *priv = GTK_BUTTON_GET_PRIVATE (activatable);
    
      if (!action)
        return;
    
      if (gtk_action_is_visible (action))
        gtk_widget_show (GTK_WIDGET (activatable));
      else
        gtk_widget_hide (GTK_WIDGET (activatable));
      
      gtk_widget_set_sensitive (GTK_WIDGET (activatable), gtk_action_is_sensitive (action));
    
      ...
      
      if (priv->use_action_appearance)
        {
          if (gtk_action_get_stock_id (action))
    	foo_bar_set_stock (button, gtk_action_get_stock_id (action));
          else if (gtk_action_get_label (action))
    	foo_bar_set_label (button, gtk_action_get_label (action));
    
          ...
    
        }
    }
    
    static void
    foo_bar_activatable_update (GtkActivatable       *activatable,
    			       GtkAction            *action,
    			       const gchar          *property_name)
    {
      FooBarPrivate *priv = FOO_BAR_GET_PRIVATE (activatable);
    
      if (strcmp (property_name, "visible") == 0)
        {
          if (gtk_action_is_visible (action))
    	gtk_widget_show (GTK_WIDGET (activatable));
          else
    	gtk_widget_hide (GTK_WIDGET (activatable));
        }
      else if (strcmp (property_name, "sensitive") == 0)
        gtk_widget_set_sensitive (GTK_WIDGET (activatable), gtk_action_is_sensitive (action));
    
      ...
    
      if (!priv->use_action_appearance)
        return;
    
      if (strcmp (property_name, "stock-id") == 0)
        foo_bar_set_stock (button, gtk_action_get_stock_id (action));
      else if (strcmp (property_name, "label") == 0)
        foo_bar_set_label (button, gtk_action_get_label (action));
    
      ...
    }
    ```
*/
template ActivatableT()
{
  static import gid.core.basictypes;
  static import gid.gtk3.activatable;
  static import gid.gtk3.activatable_iface_proxy;
  static import gid.gobject2.object;
  static import gid.core.utils;
  static import gid.gobject2.c.functions;
  static import gid.gobject2.c.types;
  static import gid.gobject2.gid_builder;
  static import gid.gtk3.action;
  static import gid.gtk3.c.functions;
  static import gid.gtk3.c.types;
  static import gid.gtk3.types;

  /**
      Get `relatedAction` property.
      Returns: The action that this activatable will activate and receive
        updates from for various states and possibly appearance.
        
        > #GtkActivatable implementors need to handle the this property and
        > call [gid.gtk3.activatable.Activatable.doSetRelatedAction] when it changes.
  */
  @(gid.gobject2.object._gidGenerated) @property gid.gtk3.action.Action relatedAction() nothrow
  {
    return getRelatedAction();
  }

  /**
      Set `relatedAction` property.
      Params:
        propval = The action that this activatable will activate and receive
          updates from for various states and possibly appearance.
          
          > #GtkActivatable implementors need to handle the this property and
          > call [gid.gtk3.activatable.Activatable.doSetRelatedAction] when it changes.
  */
  @(gid.gobject2.object._gidGenerated) @property void relatedAction(gid.gtk3.action.Action propval) nothrow
  {
    setRelatedAction(propval);
  }

  /**
      Get `useActionAppearance` property.
      Returns: Whether this activatable should reset its layout
        and appearance when setting the related action or when
        the action changes appearance.
        
        See the #GtkAction documentation directly to find which properties
        should be ignored by the #GtkActivatable when this property is false.
        
        > #GtkActivatable implementors need to handle this property
        > and call [gid.gtk3.activatable.Activatable.syncActionProperties] on the activatable
        > widget when it changes.
  */
  @(gid.gobject2.object._gidGenerated) @property bool useActionAppearance() nothrow
  {
    return getUseActionAppearance();
  }

  /**
      Set `useActionAppearance` property.
      Params:
        propval = Whether this activatable should reset its layout
          and appearance when setting the related action or when
          the action changes appearance.
          
          See the #GtkAction documentation directly to find which properties
          should be ignored by the #GtkActivatable when this property is false.
          
          > #GtkActivatable implementors need to handle this property
          > and call [gid.gtk3.activatable.Activatable.syncActionProperties] on the activatable
          > widget when it changes.
  */
  @(gid.gobject2.object._gidGenerated) @property void useActionAppearance(bool propval) nothrow
  {
    setUseActionAppearance(propval);
  }

  /**
      This is called to update the activatable completely, this is called
      internally when the #GtkActivatable:related-action property is set
      or unset and by the implementing class when
      #GtkActivatable:use-action-appearance changes.
  
      Params:
        action = the related #GtkAction or null
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncSyncActionProperties`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncSyncActionProperties(gid.gtk3.action.Action action = null)
  {
    auto _klass = cast(GtkActivatableIface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk3.activatable.Activatable._getGType);
    if (!_klass || !_klass.syncActionProperties)
      return;

    _klass.syncActionProperties(cast(GtkActivatable*)this._cPtr, action ? cast(GtkAction*)action._cPtr(No.Dup) : null);
  }

  /**
      Called to update the activatable when its related action’s properties change.
      You must check the #GtkActivatable:use-action-appearance property only apply action
      properties that are meant to effect the appearance accordingly.
  
      Params:
        action = 
        propertyName = 
  
      Interface virtual method: calls the C implementation of the interface of the object's class (or of the
      nearest C ancestor class of a D subclass type, a no-op if it does not implement the interface), use `super.vfuncUpdate`
      to chain up from an override.
      Overrides are installed in the interface structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  @(gid.gobject2.object._gidIfaceVfunc)
  protected void vfuncUpdate(gid.gtk3.action.Action action, string propertyName)
  {
    auto _klass = cast(GtkActivatableIface*)g_type_interface_peek(cast(GTypeClass*)_vfuncClass, gid.gtk3.activatable.Activatable._getGType);
    if (!_klass || !_klass.update)
      return;

    const(char)* _propertyName = propertyName.toCString!(No.Malloc, No.Nullable);
    _klass.update(cast(GtkActivatable*)this._cPtr, action ? cast(GtkAction*)action._cPtr(No.Dup) : null, _propertyName);
  }

  /**
      This is a utility function for #GtkActivatable implementors.
      
      When implementing #GtkActivatable you must call this when
      handling changes of the #GtkActivatable:related-action, and
      you must also use this to break references in #GObject->dispose().
      
      This function adds a reference to the currently set related
      action for you, it also makes sure the #GtkActivatable->update()
      method is called when the related #GtkAction properties change
      and registers to the action’s proxy list.
      
      > Be careful to call this before setting the local
      > copy of the #GtkAction property, since this function uses
      > [gid.gtk3.activatable.Activatable.getRelatedAction] to retrieve the
      > previous action.
  
      Params:
        action = the #GtkAction to set
  */
  override void doSetRelatedAction(gid.gtk3.action.Action action) nothrow
  {
    gtk_activatable_do_set_related_action(cast(GtkActivatable*)this._cPtr, action ? cast(GtkAction*)action._cPtr(No.Dup) : null);
  }

  /**
      Gets the related #GtkAction for activatable.
      Returns: the related #GtkAction if one is set.
  */
  override gid.gtk3.action.Action getRelatedAction() nothrow
  {
    GtkAction* _cretval;
    _cretval = gtk_activatable_get_related_action(cast(GtkActivatable*)this._cPtr);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid.gtk3.action.Action)(cast(GtkAction*)_cretval, No.Take);
    return _retval;
  }

  /**
      Gets whether this activatable should reset its layout
      and appearance when setting the related action or when
      the action changes appearance.
      Returns: whether activatable uses its actions appearance.
  */
  override bool getUseActionAppearance() nothrow
  {
    bool _retval;
    _retval = cast(bool)gtk_activatable_get_use_action_appearance(cast(GtkActivatable*)this._cPtr);
    return _retval;
  }

  /**
      Sets the related action on the activatable object.
      
      > #GtkActivatable implementors need to handle the #GtkActivatable:related-action
      > property and call [gid.gtk3.activatable.Activatable.doSetRelatedAction] when it changes.
  
      Params:
        action = the #GtkAction to set
  */
  override void setRelatedAction(gid.gtk3.action.Action action) nothrow
  {
    gtk_activatable_set_related_action(cast(GtkActivatable*)this._cPtr, action ? cast(GtkAction*)action._cPtr(No.Dup) : null);
  }

  /**
      Sets whether this activatable should reset its layout and appearance
      when setting the related action or when the action changes appearance
      
      > #GtkActivatable implementors need to handle the
      > #GtkActivatable:use-action-appearance property and call
      > [gid.gtk3.activatable.Activatable.syncActionProperties] to update activatable
      > if needed.
  
      Params:
        useAppearance = whether to use the actions appearance
  */
  override void setUseActionAppearance(bool useAppearance) nothrow
  {
    gtk_activatable_set_use_action_appearance(cast(GtkActivatable*)this._cPtr, useAppearance);
  }

  /**
      This is called to update the activatable completely, this is called
      internally when the #GtkActivatable:related-action property is set
      or unset and by the implementing class when
      #GtkActivatable:use-action-appearance changes.
  
      Params:
        action = the related #GtkAction or null
  */
  override void syncActionProperties(gid.gtk3.action.Action action = null) nothrow
  {
    gtk_activatable_sync_action_properties(cast(GtkActivatable*)this._cPtr, action ? cast(GtkAction*)action._cPtr(No.Dup) : null);
  }

  /// True if the D class T overrides any vfunc method of gid.gtk3.activatable.Activatable (DiG)
  enum bool _ifaceVfuncsOverridden_gid_gtk3_activatable_Activatable(T) = !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncSyncActionProperties", true)[0], gid.gobject2.object._gidIfaceVfunc) || !imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncUpdate", true)[0], gid.gobject2.object._gidIfaceVfunc);

  /**
      Install the C trampolines of the gid.gtk3.activatable.Activatable vfunc methods which a D class overrides into the interface
      structure of its GType (DiG, see gid.gobject2.object.DigSubclass). Overriding a vfunc method which has no
      trampoline is a compile error.
      Params:
        T = D class
        iface = Interface structure of the GType registered for T
  */
  static void _installIfaceVfuncs_gid_gtk3_activatable_Activatable(T)(void* iface) nothrow
  {
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncSyncActionProperties", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk3_activatable_Activatable(iface, "sync_action_properties");
    static if (!imported!"std.traits".hasUDA!(__traits(getOverloads, T, "vfuncUpdate", true)[0], gid.gobject2.object._gidIfaceVfunc))
      _installIfaceVfunc_gid_gtk3_activatable_Activatable(iface, "update");
  }

  private static void _installIfaceVfunc_gid_gtk3_activatable_Activatable(void* iface, string vfunc) nothrow
  {
    auto _klass = cast(GtkActivatableIface*)iface;

    switch (vfunc)
    {
      case "sync_action_properties":
      {
        static extern(C) void _vfuncSyncActionPropertiesTramp(GtkActivatable* activatable, GtkAction* action) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)activatable);
          if (!_obj)
          {
            auto _klass = cast(GtkActivatableIface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)activatable), gid.gtk3.activatable.Activatable._getGType);
            if (_klass && _klass.syncActionProperties)
              return (cast(typeof(&_vfuncSyncActionPropertiesTramp))_klass.syncActionProperties)(activatable, action);
            return;
          }

          try
          {
            _obj.vfuncSyncActionProperties(gid.gobject2.object.ObjectWrap._getDObject!(gid.gtk3.action.Action)(cast(void*)action, No.Take));
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk3.activatable.Activatable.vfuncSyncActionProperties");
          }
        }

        _klass.syncActionProperties = cast(typeof(_klass.syncActionProperties))&_vfuncSyncActionPropertiesTramp;
        break;
      }
      case "update":
      {
        static extern(C) void _vfuncUpdateTramp(GtkActivatable* activatable, GtkAction* action, const(char)* propertyName) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(typeof(this))(cast(void*)activatable);
          if (!_obj)
          {
            auto _klass = cast(GtkActivatableIface*)g_type_interface_peek(cast(GTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)activatable), gid.gtk3.activatable.Activatable._getGType);
            if (_klass && _klass.update)
              return (cast(typeof(&_vfuncUpdateTramp))_klass.update)(activatable, action, propertyName);
            return;
          }

          string _propertyName = propertyName.fromCString!(No.Free);

          try
          {
            _obj.vfuncUpdate(gid.gobject2.object.ObjectWrap._getDObject!(gid.gtk3.action.Action)(cast(void*)action, No.Take), _propertyName);
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid.gtk3.activatable.Activatable.vfuncUpdate");
          }
        }

        _klass.update = cast(typeof(_klass.update))&_vfuncUpdateTramp;
        break;
      }
      default:
      break;
    }
  }
}

/// Fluent builder implementation template for [gid.gtk3.activatable.Activatable]
template ActivatableGidBuilderT()
{
  static import gid.core.basictypes;
  static import gid.gtk3.activatable;
  static import gid.gtk3.activatable_iface_proxy;
  static import gid.gobject2.object;
  static import gid.core.utils;
  static import gid.gobject2.c.functions;
  static import gid.gobject2.c.types;
  static import gid.gobject2.gid_builder;
  static import gid.gtk3.action;
  static import gid.gtk3.c.functions;
  static import gid.gtk3.c.types;
  static import gid.gtk3.types;

  /**
      Set `relatedAction` property.
      Params:
        propval = The action that this activatable will activate and receive
          updates from for various states and possibly appearance.
          
          > #GtkActivatable implementors need to handle the this property and
          > call [gid.gtk3.activatable.Activatable.doSetRelatedAction] when it changes.
      Returns: Builder instance for fluent chaining
  */
  T relatedAction(gid.gtk3.action.Action propval) nothrow
  {
    return setProperty("related-action", propval);
  }

  /**
      Set `useActionAppearance` property.
      Params:
        propval = Whether this activatable should reset its layout
          and appearance when setting the related action or when
          the action changes appearance.
          
          See the #GtkAction documentation directly to find which properties
          should be ignored by the #GtkActivatable when this property is false.
          
          > #GtkActivatable implementors need to handle this property
          > and call [gid.gtk3.activatable.Activatable.syncActionProperties] on the activatable
          > widget when it changes.
      Returns: Builder instance for fluent chaining
  */
  T useActionAppearance(bool propval) nothrow
  {
    return setProperty("use-action-appearance", propval);
  }
}
