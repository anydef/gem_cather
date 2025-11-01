@tool
extends EditorScript


func _run() -> void:
	var text: String = "%s the %s"
	print(text % ["Gandalf", "Grey"])
	pass
