# Doubly linked list, like the linked_list of the P31 course (TP3)
# Each value is in its own node, and each node knows the node before it (prev) and the node after it (next)
# With a node in hand, adding or removing is O(1): only the links change, the other nodes do not move
# Finding a value or the node of an index is O(n): we must follow the links from the head
# Used by Queue (FIFO) and by the buckets of StringHashMap
class_name LinkedList
extends RefCounted


# One node of the list
# It extends Object and not RefCounted: two nodes point to each other (next and prev),
# and two RefCounted objects that point to each other are never freed (a reference cycle)
# So the list frees its nodes itself, like ll_deinit in C
class ListNode extends Object:
	var value: Variant = null
	var prev: ListNode = null
	var next: ListNode = null


# First and last nodes, null when the list is empty
var _head: ListNode = null
var _tail: ListNode = null
# The number of nodes is kept, so size() is O(1) and does not follow the links
var _size: int = 0


# When the list itself is freed, its nodes are freed too
# Godot does not let a RefCounted call its own functions while it is freed, so the loop of clear() is written again here
func _notification(what: int) -> void:
	if what == NOTIFICATION_PREDELETE:
		var node: ListNode = _head
		while node != null:
			var next_node: ListNode = node.next
			node.free()
			node = next_node


func size() -> int:
	return _size


func is_empty() -> bool:
	return _head == null


func get_head() -> ListNode:
	return _head


func get_tail() -> ListNode:
	return _tail


# Adds a value in a new node at the end of the list, and returns this node
func append(value: Variant) -> ListNode:
	var node: ListNode = ListNode.new()
	node.value = value
	node.prev = _tail
	if _tail == null:
		_head = node
	else:
		_tail.next = node
	_tail = node
	_size += 1
	return node


# Adds a value in a new node at the start of the list, and returns this node
func prepend(value: Variant) -> ListNode:
	var node: ListNode = ListNode.new()
	node.value = value
	node.next = _head
	if _head == null:
		_tail = node
	else:
		_head.prev = node
	_head = node
	_size += 1
	return node


# Removes a node of this list: the nodes before and after it are linked together
func remove_node(node: ListNode) -> void:
	if node.prev == null:
		_head = node.next
	else:
		node.prev.next = node.next
	if node.next == null:
		_tail = node.prev
	else:
		node.next.prev = node.prev
	node.free()
	_size -= 1


# Removes the first node and returns its value, the list must not be empty
func pop_front() -> Variant:
	var value: Variant = _head.value
	remove_node(_head)
	return value


# Removes and frees all the nodes
func clear() -> void:
	var node: ListNode = _head
	while node != null:
		var next_node: ListNode = node.next
		node.free()
		node = next_node
	_head = null
	_tail = null
	_size = 0
