tool
extends EditorPlugin

var Cut_Godots_Setup


func _enter_tree():
	Cut_Godots_Setup = preload("cut_importer_plugin.gd").new()
	add_import_plugin(Cut_Godots_Setup)


func _exit_tree():
	remove_import_plugin(Cut_Godots_Setup)
	Cut_Godots_Setup = null
