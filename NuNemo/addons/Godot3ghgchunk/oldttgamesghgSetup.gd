tool
extends EditorPlugin

var oldttgamesghg


func _enter_tree():
	oldttgamesghg = preload("ghg_importer_plugin.gd").new()
	add_import_plugin(oldttgamesghg)


func _exit_tree():
	remove_import_plugin(oldttgamesghg)
	oldttgamesghg = null
