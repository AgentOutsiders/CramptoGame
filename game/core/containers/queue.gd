# Queue (FIFO: first in, first out), like the queue of the P31 course (TP4)
# Built on a LinkedList: we add at the tail and we remove at the head, both in O(1)
# Used for the "Imprévus" of the week: the next one is always at the front
class_name Queue
extends RefCounted

var _list: LinkedList = LinkedList.new()


func size() -> int:
	return _list.size()


func is_empty() -> bool:
	return _list.is_empty()


# Adds a value at the end of the queue
func enqueue(value: Variant) -> void:
	_list.append(value)


# Value at the front of the queue, without removing it, the queue must not be empty
func front() -> Variant:
	return _list.get_head().value


# Removes the value at the front of the queue and returns it, the queue must not be empty
func dequeue() -> Variant:
	return _list.pop_front()


func clear() -> void:
	_list.clear()
