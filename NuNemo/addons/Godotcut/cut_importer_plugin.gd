tool
extends EditorImportPlugin
class_name Nemo_Cutscene_Animation_

const SEEK_SET = 0
const SEEK_CUR = 1
const SEEK_END = 2

func custom_seek(file, offset, whence = SEEK_SET):
	var target = 0
	match whence:
		SEEK_SET:
			target = offset
		SEEK_CUR:
			target = file.get_position() + offset
		SEEK_END:
			target = file.get_len() + offset
		_:
			return false
			
	if target < 0 or target > file.get_len():
		return false
		
	file.seek(target)
	return true

func get_importer_name():
	return "cut"
	
func get_visible_name():
	return "Finding Nemo Cutscene"

func get_recognized_extensions():
	return ["cut"]
	
func get_priority():
	return 1.0
	
func get_import_order():
	return 0
	
func get_save_extension():
	return "scn"
	
func get_resource_type():
	return "PackedScene"
	
func get_preset_count():
	return 1
	
func get_preset_name(i):
	return "Default"
	
func get_import_options(preset):
	return []
	
func read_camera_matrix(f):
	var m = []
	
	for i in range(16):
		m.append(f.get_float())
		
	var x = Vector3(m[0], m[1], m[2])
	var y = Vector3(m[4], m[5], m[6])
	var z = Vector3(m[8], m[9], m[10])
	
	var origin = Vector3(m[12],m[13], m[14])
	
	var basis = Basis(x, y, z)
	
	return Transform(basis, origin)
	
func cut_importV1_V2(f: File):
	
	var root = Spatial.new()
	root.name = "Cutscene"
	
	var offsets = []
	var booleans = []
	
	var cameras = []
	var characters = []
	
	var fps = 30.0
	
	f.endian_swap = false
	
	var version = f.get_32()
	if version == int(1):
		var EntrySize1 = f.get_32() & 0xFFFF
		var FloatCount = f.get_float()
		var EntrySize2 = f.get_32() & 0xFFFF
		var EntrySize3 = f.get_32() & 0xFFFF
		var EntrySize4 = f.get_32() & 0xFFFF
		var EntrySize5 = f.get_32() & 0xFFFF
		var EntrySize6 = f.get_32() & 0xFFFF
		var EntrySize7 = f.get_32() & 0xFFFF
		var EntrySize8 = f.get_32() & 0xFFFF
		var EntrySize9 = f.get_32() & 0xFFFF
		var EntrySize10 = f.get_32() & 0xFFFF
		var cameracount = f.get_32()
		var EntrySize11 = f.get_32() & 0xFFFF
		var EntrySize12 = f.get_32() & 0xFFFF
		var EntrySize13 = f.get_32() & 0xFFFF
		var int1 = f.get_8()
		var int2 = f.get_8()
		var int3 = f.get_8()
		var int4 = f.get_8()
		var int5 = f.get_8()
		var int6 = f.get_8()
		var int7 = f.get_8()
		var int8 = f.get_8()
		var int9 = f.get_8()
		var int10 = f.get_8()
		var int11 = f.get_8()
		var int12 = f.get_8()
		var EntrySize14 = f.get_32() & 0xFFFF
		for i in range(cameracount):
			var camera_data = {}
			camera_data["matrix"] = read_camera_matrix(f)
			camera_data["position"] = camera_data["matrix"].origin
			camera_data["rotation"] = camera_data["matrix"].basis
			f.get_32()
			f.get_32()
			f.get_32()
			f.get_32()
			cameras.append(camera_data)
			
			var camera = Camera.new()
			camera.name = "Camera_" + str(i)
			root.add_child(camera)
			camera.owner = root
			
			
			camera.transform = camera_data["matrix"]
			camera.current = (i == 0)
	elif version == int(2):
		var EntrySize1 = f.get_32() & 0xFFFF
		var FloatCount = f.get_float()
		var EntrySize2 = f.get_32() & 0xFFFF
		var EntrySize3 = f.get_32() & 0xFFFF
		var EntrySize4 = f.get_32() & 0xFFFF
		var EntrySize5 = f.get_32() & 0xFFFF
		var EntrySize6 = f.get_32() & 0xFFFF
		var EntrySize7 = f.get_32() & 0xFFFF
		var EntrySize8 = f.get_32() & 0xFFFF
		var EntrySize9 = f.get_32() & 0xFFFF
		var EntrySize10 = f.get_32() & 0xFFFF
		var EntrySize11 = f.get_32() & 0xFFFF
		var EntrySize12 = f.get_32() & 0xFFFF
		var EntrySize13 = f.get_32() & 0xFFFF
		var EntrySize14 = f.get_32() & 0xFFFF
		var EntrySize15 = f.get_32() & 0xFFFF
		var EntrySize16 = f.get_32() & 0xFFFF
		var EntrySize17 = f.get_32() & 0xFFFF
		var EntrySize18 = f.get_32() & 0xFFFF
		var cameracount = f.get_32()
		var EntrySize19 = f.get_32() & 0xFFFF
		var EntrySize20 = f.get_32() & 0xFFFF
		var EntrySize21 = f.get_32() & 0xFFFF
		var int1 = f.get_8()
		var int2 = f.get_8()
		var int3 = f.get_8()
		var int4 = f.get_8()
		var int5 = f.get_8()
		var int6 = f.get_8()
		var int7 = f.get_8()
		var int8 = f.get_8()
		var int9 = f.get_8()
		var int10 = f.get_8()
		var int11 = f.get_8()
		var int12 = f.get_8()
		var EntrySize22 = f.get_32() & 0xFFFF
		
		
		for i in range(cameracount):
			var camera_data = {}
			camera_data["matrix"] = read_camera_matrix(f)
			camera_data["position"] = camera_data["matrix"].origin
			camera_data["rotation"] = camera_data["matrix"].basis
			f.get_32()
			f.get_32()
			f.get_32()
			f.get_32()
			cameras.append(camera_data)
			
			var camera = Camera.new()
			camera.name = "Camera_" + str(i)
			root.add_child(camera)
			camera.owner = root
			
			
			camera.transform = camera_data["matrix"]
			camera.current = (i == 0)
			
	var scene = PackedScene.new()
	scene.pack(root)
	root.free()
	
	return scene
		
		
	
func import(source_file, save_path, options, platform_variants, gen_files):
	var f = File.new()
	f.open(source_file, File.READ)
	
	var scene = cut_importV1_V2(f)
	
	f.close()
	
	return ResourceSaver.save(save_path + "." + get_save_extension(), scene)
