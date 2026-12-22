tool
extends EditorPlugin

var oldttgameslgt


func _enter_tree():
	oldttgameslgt = preload("lgt_importer_plugin.gd").new()
	add_import_plugin(oldttgameslgt)


func _exit_tree():
	remove_import_plugin(oldttgameslgt)
	oldttgameslgt = null
