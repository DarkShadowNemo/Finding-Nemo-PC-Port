tool
extends EditorImportPlugin

var AI_DATA = load("res://addons/Godot3ai/MyAIResource.gd")

func read_ai_name(buffer):
	var result = ""
	var name_bytes = PoolByteArray()
	for byte in buffer:
		if byte == 0:
			break
		result+=char(byte)
	return result

func get_importer_name():
	return "ai"
	
func get_visible_name():
	return "Finding Nemo ai"
	
func get_recognized_extensions():
	return ["ai"]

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
	
	var resources = aiList.new()
	resources.ai_entries = []
	
	var version = f.get_32()
	if version == int(1):
		var aicount = f.get_32()
		if aicount == int(0):
			pass
		elif aicount != 0:
			for i in range(aicount):
				var resource = aiai.new() 
				var ainame = f.get_buffer(16)
				var type1 = f.get_32()
				resource.visible_name = ainame.get_string_from_ascii()
				
				if type1 == int(0):
					pass
				elif type1 == int(1) or type1 == int(2):
					var scales = f.get_float()
					var posx = f.get_float()
					var posy = f.get_float()
					var posz = f.get_float()
					resource.scale = Vector3(scales,scales,scales)
					resource.position = Vector3(posx,posy,-posz)
					if type1 == int(2):
						
						var rotx = f.get_float()
						var roty = f.get_float()
						var rotz = f.get_float()
						resource.rotation = Vector3(rotx,roty,rotz)
				resources.ai_entries.append(resource)
	f.close()
	return ResourceSaver.save(save_path + ".res", resources, ResourceSaver.FLAG_CHANGE_PATH)
	
