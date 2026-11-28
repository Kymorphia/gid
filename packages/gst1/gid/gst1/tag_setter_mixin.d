/// Module for [TagSetter] interface mixin
module gid.gst1.tag_setter_mixin;

public import gid.core.basictypes;
public import gid.gst1.tag_setter;
public import gid.gst1.tag_setter_iface_proxy;
public import gid.core.utils;
public import gid.gobject2.gid_builder;
public import gid.gobject2.object;
public import gid.gobject2.value;
public import gid.gst1.c.functions;
public import gid.gst1.c.types;
public import gid.gst1.tag_list;
public import gid.gst1.types;

/**
    Element interface that allows setting of media metadata.
    
    Elements that support changing a stream's metadata will implement this
    interface. Examples of such elements are 'vorbisenc', 'theoraenc' and
    'id3v2mux'.
    
    If you just want to retrieve metadata in your application then all you
    need to do is watch for tag messages on your pipeline's bus. This
    interface is only for setting metadata, not for extracting it. To set tags
    from the application, find tagsetter elements and set tags using e.g.
    [gid.gst1.tag_setter.TagSetter.mergeTags] or [gid.gst1.tag_setter.TagSetter.addTags]. Also consider
    setting the #GstTagMergeMode that is used for tag events that arrive at the
    tagsetter element (default mode is to keep existing tags).
    The application should do that before the element goes to [gid.gst1.types.State.Paused].
    
    Elements implementing the #GstTagSetter interface often have to merge
    any tags received from upstream and the tags set by the application via
    the interface. This can be done like this:
    
    ```c
    GstTagMergeMode merge_mode;
    const GstTagList *application_tags;
    const GstTagList *event_tags;
    GstTagSetter *tagsetter;
    GstTagList *result;
    
    tagsetter = GST_TAG_SETTER (element);
    
    merge_mode = gst_tag_setter_get_tag_merge_mode (tagsetter);
    application_tags = gst_tag_setter_get_tag_list (tagsetter);
    event_tags = (const GstTagList *) element->event_tags;
    
    GST_LOG_OBJECT (tagsetter, "merging tags, merge mode = %d", merge_mode);
    GST_LOG_OBJECT (tagsetter, "event tags: %" GST_PTR_FORMAT, event_tags);
    GST_LOG_OBJECT (tagsetter, "set   tags: %" GST_PTR_FORMAT, application_tags);
    
    result = gst_tag_list_merge (application_tags, event_tags, merge_mode);
    
    GST_LOG_OBJECT (tagsetter, "final tags: %" GST_PTR_FORMAT, result);
    ```
*/
template TagSetterT()
{
  static import gid.core.basictypes;
  static import gid.gst1.tag_setter;
  static import gid.gst1.tag_setter_iface_proxy;
  static import gid.gobject2.object;
  static import gid.core.utils;
  static import gid.gobject2.gid_builder;
  static import gid.gobject2.value;
  static import gid.gst1.c.functions;
  static import gid.gst1.c.types;
  static import gid.gst1.tag_list;
  static import gid.gst1.types;

  /**
      Adds the given tag / GValue pair on the setter using the given merge mode.
  
      Params:
        mode = the mode to use
        tag = tag to set
        value = GValue to set for the tag
  */
  override void addTagValue(gid.gst1.types.TagMergeMode mode, string tag, gid.gobject2.value.Value value) nothrow
  {
    const(char)* _tag = tag.toCString!(No.Malloc, No.Nullable);
    gst_tag_setter_add_tag_value(cast(GstTagSetter*)this._cPtr, mode, _tag, value ? cast(const(GValue)*)value._cPtr(No.Dup) : null);
  }

  /**
      Returns the current list of tags the setter uses.  The list should not be
      modified or freed.
      
      This function is not thread-safe.
      Returns: a current snapshot of the
                 taglist used in the setter or null if none is used.
  */
  override gid.gst1.tag_list.TagList getTagList() nothrow
  {
    const(GstTagList)* _cretval;
    _cretval = gst_tag_setter_get_tag_list(cast(GstTagSetter*)this._cPtr);
    auto _retval = _cretval ? new gid.gst1.tag_list.TagList(cast(void*)_cretval, No.Take) : null;
    return _retval;
  }

  /**
      Queries the mode by which tags inside the setter are overwritten by tags
      from events
      Returns: the merge mode used inside the element.
  */
  override gid.gst1.types.TagMergeMode getTagMergeMode() nothrow
  {
    GstTagMergeMode _cretval;
    _cretval = gst_tag_setter_get_tag_merge_mode(cast(GstTagSetter*)this._cPtr);
    gid.gst1.types.TagMergeMode _retval = cast(gid.gst1.types.TagMergeMode)_cretval;
    return _retval;
  }

  /**
      Merges the given list into the setter's list using the given mode.
  
      Params:
        list = a tag list to merge from
        mode = the mode to merge with
  */
  override void mergeTags(gid.gst1.tag_list.TagList list, gid.gst1.types.TagMergeMode mode) nothrow
  {
    gst_tag_setter_merge_tags(cast(GstTagSetter*)this._cPtr, list ? cast(const(GstTagList)*)list._cPtr(No.Dup) : null, mode);
  }

  /**
      Reset the internal taglist. Elements should call this from within the
      state-change handler.
  */
  override void resetTags() nothrow
  {
    gst_tag_setter_reset_tags(cast(GstTagSetter*)this._cPtr);
  }

  /**
      Sets the given merge mode that is used for adding tags from events to tags
      specified by this interface. The default is #GST_TAG_MERGE_KEEP, which keeps
      the tags set with this interface and discards tags from events.
  
      Params:
        mode = The mode with which tags are added
  */
  override void setTagMergeMode(gid.gst1.types.TagMergeMode mode) nothrow
  {
    gst_tag_setter_set_tag_merge_mode(cast(GstTagSetter*)this._cPtr, mode);
  }
}

/// Fluent builder implementation template for [gid.gst1.tag_setter.TagSetter]
template TagSetterGidBuilderT()
{
  static import gid.core.basictypes;
  static import gid.gst1.tag_setter;
  static import gid.gst1.tag_setter_iface_proxy;
  static import gid.gobject2.object;
  static import gid.core.utils;
  static import gid.gobject2.gid_builder;
  static import gid.gobject2.value;
  static import gid.gst1.c.functions;
  static import gid.gst1.c.types;
  static import gid.gst1.tag_list;
  static import gid.gst1.types;
}
