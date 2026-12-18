tool
extends EditorPlugin

var oldttgamesai


func _enter_tree():
	oldttgamesai = preload("ai_importer_plugin.gd").new()
	add_import_plugin(oldttgamesai)


func _exit_tree():
	remove_import_plugin(oldttgamesai)
	oldttgamesai = null
