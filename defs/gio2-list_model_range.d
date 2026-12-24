//!class ListModelRange pre
//!kind ListModelRange Namespace
//!inhibit init funcs imports

import gid.gio2.list_model;
import gid.gobject2.object;

/**
 * A random-access range over the items of a [gid.gio2.list_model.ListModel], with each item
 * cast to type T.
 * The range reflects the current contents of the list model. If the list model is modified
 * while the range is in use (for example by adding or removing items), the range may no
 * longer be valid.
 * Params:
 *   T = the type to cast each item to (defaults to [gid.gobject2.object.ObjectWrap])
 */
struct ListModelRange(T = gid.gobject2.object.ObjectWrap)
  if (is(T : gid.gobject2.object.ObjectWrap))
{
  private gid.gio2.list_model.ListModel _model; /// The list model
  private size_t _start; /// Start index of the range in the list model
  private size_t _end; /// End index of the range in the list model (exclusive)

  /**
   * Create a range over all items of a list model.
   * Params:
   *   model = the list model
   */
  this(gid.gio2.list_model.ListModel model)
  {
    _model = model;
    _end = model ? model.getNItems() : 0;
  }

  /**
   * Create a range over a slice of the items of a list model.
   * Params:
   *   model = the list model
   *   start = the start index of the slice
   *   end = the end index of the slice (exclusive)
   */
  this(gid.gio2.list_model.ListModel model, size_t start, size_t end)
  {
    assert(start <= end, "ListModelRange start index is greater than end index");
    _model = model;
    _start = start;
    _end = end;
  }

  /// Returns true if the range is empty.
  @property bool empty() const nothrow
  {
    return _start >= _end;
  }

  /// Returns the number of items in the range.
  @property size_t length() const nothrow
  {
    return _end - _start;
  }

  ///
  alias opDollar = length;

  /// Returns the first item in the range.
  @property T front()
  {
    assert(!empty, "ListModelRange is empty");
    return this[0];
  }

  /// Returns the last item in the range.
  @property T back()
  {
    assert(!empty, "ListModelRange is empty");
    return this[length - 1];
  }

  /// Remove the first item from the range.
  void popFront() nothrow
  {
    assert(!empty, "ListModelRange is empty");
    _start++;
  }

  /// Remove the last item from the range.
  void popBack() nothrow
  {
    assert(!empty, "ListModelRange is empty");
    _end--;
  }

  /// Returns a copy of the range.
  @property typeof(this) save()
  {
    return this;
  }

  /**
   * Get the item at an index in the range.
   * Params:
   *   i = the index of the item in the range
   * Returns: the item at the index
   */
  T opIndex(size_t i)
  {
    assert(i < length, "ListModelRange index out of range");
    return _model.getItem!T(cast(uint)(_start + i));
  }

  /// Returns a copy of the range.
  typeof(this) opSlice()
  {
    return this;
  }

  /**
   * Get a slice of the range.
   * Params:
   *   i = the start index of the slice
   *   j = the end index of the slice (exclusive)
   * Returns: the slice of the range
   */
  typeof(this) opSlice(size_t i, size_t j)
  {
    assert(i <= j && j <= length, "ListModelRange slice out of range");
    return typeof(this)(_model, _start + i, _start + j);
  }
}
