# Binary heap, like the heap of the P31 course (TP5)
# It is an almost complete binary tree, stored in an Array without any pointer:
# the children of the index i are at 2i + 1 and 2i + 2, its parent is at (i - 1) / 2
# The root (index 0) is always the value that comes first for the compare function
# compare(a, b) returns true when a must come before b, like the function given to Array.sort_custom
# Used for the heap sort of the cards of the day (see GameManager.get_slot_choices)
class_name Heap
extends RefCounted

# The tree, level by level
var _values: Array = []
# Order of the values, it defines the heap property: a parent always comes before its children
var _compare: Callable


func _init(compare: Callable) -> void:
	_compare = compare


@warning_ignore("integer_division")
static func parent(index: int) -> int:
	return (index - 1) / 2


static func left_child(index: int) -> int:
	return 2 * index + 1


static func right_child(index: int) -> int:
	return 2 * index + 2


func size() -> int:
	return _values.size()


func is_empty() -> bool:
	return _values.is_empty()


# Value that comes first, without removing it, the heap must not be empty
func top() -> Variant:
	return _values[0]


# The value is added at the end of the tree, then it goes up to its place: O(log n)
func insert(value: Variant) -> void:
	_values.push_back(value)
	_sift_up(_values.size() - 1)


# Removes the root and returns it: the last value takes its place, then goes down to its place: O(log n)
func extract() -> Variant:
	var first: Variant = _values[0]
	var last: Variant = _values.pop_back()
	if not _values.is_empty():
		_values[0] = last
		_sift_down(0)
	return first


# Swaps the value with its parent while it comes before it
func _sift_up(index: int) -> void:
	while index > 0 and _compare.call(_values[index], _values[parent(index)]):
		_swap(index, parent(index))
		index = parent(index)


# Swaps the value with its first child while one of its children comes before it
func _sift_down(index: int) -> void:
	var count: int = _values.size()
	while true:
		var best: int = index
		var left: int = left_child(index)
		var right: int = right_child(index)
		if left < count and _compare.call(_values[left], _values[best]):
			best = left
		if right < count and _compare.call(_values[right], _values[best]):
			best = right
		if best == index:
			return
		_swap(index, best)
		index = best


func _swap(first: int, second: int) -> void:
	var value: Variant = _values[first]
	_values[first] = _values[second]
	_values[second] = value


# Heap sort: all the values go in a heap, then they leave it one by one, the first one first
# O(n log n), returns a new sorted Array and does not change the given one
static func heap_sort(values: Array, compare: Callable) -> Array:
	var heap: Heap = Heap.new(compare)
	for value in values:
		heap.insert(value)
	var sorted_values: Array = []
	while not heap.is_empty():
		sorted_values.push_back(heap.extract())
	return sorted_values
