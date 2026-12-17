# Hash table with chaining, like the hash_map of the P31 course (TP6)
# The keys are texts. A key is turned into a number by a hash function (str_hash of the course),
# then this number is reduced with % to the index of a bucket
# Each bucket is a LinkedList of KeyValuePair: when two keys fall in the same bucket (a collision),
# both are in its list, and we compare the keys to find the right one
# With few values in each bucket, finding a key is O(1) on average
# Used by GameManager for the "Imprévus" already seen and for the resources already loaded
class_name StringHashMap
extends RefCounted

# Number of buckets when none is given: a prime number spreads the keys better with %
# It does not grow: with many more values than buckets, the lists get long and the search gets slower
const DEFAULT_BUCKET_COUNT: int = 31


# One key and its value, stored in the list of a bucket
class KeyValuePair:
	var key: String
	var value: Variant

	func _init(new_key: String, new_value: Variant) -> void:
		key = new_key
		value = new_value


var _buckets: Array[LinkedList] = []
var _size: int = 0


func _init(bucket_count: int = DEFAULT_BUCKET_COUNT) -> void:
	for index in range(bucket_count):
		_buckets.append(LinkedList.new())


# Hash function of the course (str_hash, also known as the ELF hash)
# The ints of GDScript have 64 bits: we keep 32 bits, like the uint32_t of the C version
static func str_hash(text: String) -> int:
	var hash_value: int = 0
	for index in range(text.length()):
		hash_value = ((hash_value << 4) + text.unicode_at(index)) & 0xFFFFFFFF
		var high_bits: int = hash_value & 0xF0000000
		if high_bits != 0:
			hash_value = hash_value ^ (high_bits >> 24)
		hash_value = hash_value & ~high_bits
	return hash_value


func size() -> int:
	return _size


func is_empty() -> bool:
	return _size == 0


func contains(key: String) -> bool:
	return _find_node(key) != null


# Value of the key, or default_value when the key is not in the table
func get_value(key: String, default_value: Variant = null) -> Variant:
	var node: LinkedList.ListNode = _find_node(key)
	if node == null:
		return default_value
	return (node.value as KeyValuePair).value


# Gives a value to the key: a new key is added at the head of the list of its bucket, like in the course
func set_value(key: String, value: Variant) -> void:
	var node: LinkedList.ListNode = _find_node(key)
	if node != null:
		(node.value as KeyValuePair).value = value
		return
	_get_bucket(key).prepend(KeyValuePair.new(key, value))
	_size += 1


# Removes the key and its value, nothing happens when the key is not in the table
func erase(key: String) -> void:
	var node: LinkedList.ListNode = _find_node(key)
	if node == null:
		return
	_get_bucket(key).remove_node(node)
	_size -= 1


# Removes all the keys, the buckets are kept (empty lists)
func clear() -> void:
	for bucket in _buckets:
		bucket.clear()
	_size = 0


# Bucket of a key: the hash of the key, reduced to an index of the buckets
func _get_bucket(key: String) -> LinkedList:
	return _buckets[str_hash(key) % _buckets.size()]


# Node of the key in the list of its bucket, null when the key is not in the table
func _find_node(key: String) -> LinkedList.ListNode:
	var node: LinkedList.ListNode = _get_bucket(key).get_head()
	while node != null:
		if (node.value as KeyValuePair).key == key:
			return node
		node = node.next
	return null
