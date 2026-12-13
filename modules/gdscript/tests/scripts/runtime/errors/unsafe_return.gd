var untyped_array: Array = [1, 2, 3, 4]
var var_typed_array: Array[Variant] = [1, 2, 3, 4]
var untyped_dictionary: Dictionary = {1: 2, 3: 4}
var var_typed_dictionary: Dictionary[Variant, Variant] = {1: 2, 3: 4}

class A:
	pass

class B extends A:
	pass

var a := A.new()
var ref_counted := RefCounted.new()

func test():
	print("=== Invalid Array return ===")
	(func t() -> Array[int]: return untyped_array).call()
	(func t() -> Array[int]: return var_typed_array).call()
	print("=== Invalid Dictionary return ===")
	(func t() -> Dictionary[int, int]: return untyped_dictionary).call()
	(func t() -> Dictionary[int, int]: return var_typed_dictionary).call()
	print("=== Invalid polymorphic return ===")
	(func t() -> B: return a).call()
	(func t() -> Resource: return ref_counted).call()
