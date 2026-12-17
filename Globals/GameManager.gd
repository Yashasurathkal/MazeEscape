extends Node

var collected_keys = {
	"red": false,
	"blue": false,
	"yellow": false,
	"green": false,
	"main": false
}

func collect_key(key_color: String):
	print("Collected_key: ", key_color)
	collected_keys[key_color] = true

func has_key(key_color: String) -> bool:
	print("Checking key: ", key_color)
	return collected_keys.get(key_color, false)
