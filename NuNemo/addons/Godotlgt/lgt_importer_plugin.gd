tool
extends EditorImportPlugin

func get_importer_name():
	return "lgt"
	
func get_visible_name():
	return "Finding Nemo lgt"
	
func get_recognized_extensions():
	return ["lgt"]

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
	
	var resources = lgtlist.new()
	resources.lgt_entries = []
	
	var version = f.get_32()
	if version == int(1):
		var lgtcount = f.get_32()
		for i in range(lgtcount):
			var resource = light_types.new()
			var r = f.get_8()
			var g = f.get_8()
			var b = f.get_8()
			var a = f.get_8()
			var light_type = f.get_32()
			var Light_Decay_Rate = f.get_float()
			var light_intensity = f.get_float()
			var light_posx = f.get_float()
			var light_posy = f.get_float()
			var light_posz = f.get_float()
			resource.position = Vector3(light_posx, light_posy, -light_posz)
			resource.light_intensity = float(light_intensity)
			resource.light_decay_rate = float(Light_Decay_Rate)
			resource.light_type = int(light_type)
			resource.light_rgba = Color8(r,g,b,a)
			resources.lgt_entries.append(resource)
	f.close()
	
	return ResourceSaver.save(save_path + "." + get_save_extension(), resources)
	
	
