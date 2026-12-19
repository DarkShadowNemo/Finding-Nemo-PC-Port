tool
extends EditorPlugin

var Ani_Godots_Setup


func _enter_tree():
	Ani_Godots_Setup = preload("ani_importer_plugin.gd").new()
	add_import_plugin(Ani_Godots_Setup)


func _exit_tree():
	remove_import_plugin(Ani_Godots_Setup)
	Ani_Godots_Setup = null
