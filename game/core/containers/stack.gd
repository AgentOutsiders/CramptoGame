# Stack (LIFO: last in, first out), like the stack of the P31 course (TP4)
# Built on an Array, which is a dynamic array: we only add and remove at its end,
# so push is O(1) amortized and pop is O(1), nothing is moved
# Used by the Highlighter to go through the tree of the nodes of a scene
class_name Stack
extends RefCounted

var _values: Array = []


func size() -> int:
	return _values.size()


func is_empty() -> bool:
	return _values.is_empty()


# Adds a value on the top of the stack
func push(value: Variant) -> void:
	_values.push_back(value)


# Value on the top of the stack, without removing it, the stack must not be empty
func top() -> Variant:
	return _values.back()


# Removes the value on the top of the stack and returns it, the stack must not be empty
func pop() -> Variant:
	return _values.pop_back()


func clear() -> void:
	_values.clear()
