tool
extends EditorImportPlugin

var TRG_DATA = load("res://addons/Godot3trg/MyTRGResource.gd")

func get_importer_name():
	return "trg"
	
func get_visible_name():
	return "Finding Nemo trg"
	
func get_recognized_extensions():
	return ["trg"]

func get_priority():
	return 1.0
	
func get_import_order():
	return 0
	
func get_save_extension():
	return "res"
	
func get_resource_type():
	return "Resource"

func get_preset_count():
	return 1
	
func get_preset_name(i):
	return "Default"
	
func get_import_options(preset):
	return []
	
	
func import(source_file, save_path, options, platform_variants, gen_files):
	var f = File.new()
	f.open(source_file, File.READ)
	
	var resources = trglist.new()
	resources.trg_entries = []
	
	var version = f.get_32()
	if version == int(1):
		var trgcount = f.get_32()
		if trgcount == int(0):
			pass
		elif trgcount != 0:
			for i in range(trgcount):
				var resource = trgtrg.new() 
				var trgname = f.get_buffer(16)
				resource.visible_name = trgname.get_string_from_ascii()
				var trgflag1 = f.get_32()
				var type1 = f.get_32()
				var posx = f.get_float()
				var posy = f.get_float()
				var posz = f.get_float()
				var radiuss = f.get_float()
				resource.position = Vector3(posx,posy,-posz)
				resource.radius = Vector3(radiuss,radiuss,radiuss)
				
				var type2 = f.get_32()
				var type3 = f.get_32()
				var type4 = f.get_32()
				var type5 = f.get_32()
				var type6 = f.get_32()
				var type7 = f.get_32()
				var type8 = f.get_32()
				var type9 = f.get_32()
				var type10 = f.get_32()
				var scalex = f.get_float()
				var scaley = f.get_float()
				var scalez = f.get_float()
				resource.scale = Vector3(scalex,scaley,scalez)
				f.get_8()
				f.get_8()
				f.get_8()
				f.get_8()
				f.get_8()
				f.get_8()
				f.get_8()
				f.get_8()
				f.get_32()
				resources.trg_entries.append(resource)
	
	f.close()
	return ResourceSaver.save(save_path + ".res", resources, ResourceSaver.FLAG_CHANGE_PATH)
	
	
