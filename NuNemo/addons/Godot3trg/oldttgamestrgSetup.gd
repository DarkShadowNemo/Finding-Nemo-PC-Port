tool
extends EditorPlugin

var oldttgamestrg


func _enter_tree():
	oldttgamestrg = preload("trg_importer_plugin.gd").new()
	add_import_plugin(oldttgamestrg)


func _exit_tree():
	remove_import_plugin(oldttgamestrg)
	oldttgamestrg = null
