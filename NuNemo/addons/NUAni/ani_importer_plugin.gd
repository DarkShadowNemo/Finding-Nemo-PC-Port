tool
extends EditorImportPlugin
class_name Nemo_Animation_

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
	return "ani"
	
func get_visible_name():
	return "Finding Nemo Animation"

func get_recognized_extensions():
	return ["ani"]
	
func get_priority():
	return 1.0
	
func get_import_order():
	return 0
	
func get_save_extension():
	return "res"
	
func get_resource_type():
	return "Animation"
	
func get_preset_count():
	return 1
	
func get_preset_name(i):
	return "Default"
	
func get_import_options(preset):
	return []
	
func ani_importV2(f: File):
	var offsets = []
	var booleans = []
	
	var fps = 30.0
	
	f.endian_swap = false
	
	var version = f.get_32()
	if version == 2:
		var EntrySize = f.get_32() & 0xFFFF
		var EntrySize1 = f.get_32() & 0xFFFF
		var FloatCount = f.get_float()
		var BoneCount = f.get_16()
		var offsetCount = f.get_16()
		var Type1 = f.get_32()
		var EntrySize3 = f.get_32() & 0xFFFF
		var EntrySize4 = f.get_32() & 0xFFFF
		var EntrySize5 = f.get_32() & 0xFFFF
		
		var animation = Animation.new()
		animation.length = FloatCount / fps
		
		if BoneCount == 0:
			pass
		elif BoneCount != 0:
			for i in range(BoneCount):
				
				var bone_offsets = []
				for j in range(9):
					bone_offsets.append(f.get_buffer(4))
					
				offsets.append(bone_offsets)
			for i in range(BoneCount):
				var bone_booleans = []
				for j in range(9):
					bone_booleans.append(f.get_8())
					
				booleans.append(bone_booleans)
			for i in range(BoneCount):
				var bone_name = str(i)
				
				var channels = []
				var default = [0.0,0.0,0.0,
							   0.0,0.0,0.0,
							   1.0,1.0,1.0
				]
				
				for j in range(9):
					var raw = offsets[i][j]
					var flag = booleans[i][j]
					
					var stream = StreamPeerBuffer.new()
					stream.data_array = raw
					stream.big_endian = false
					
					var channel = []
					var prop = int(j /3)
					
					var axis = j % 3
					
					if flag == 1:
						var offset = stream.get_u32() & 0xFFFF
						
						if offset < 32:
							channels.append(channel)
							continue
							
						f.seek(offset)
						
						f.seek(f.get_position()-32)
						var Size1 = f.get_32()
						var Size2 = f.get_32()
						var Size3 = f.get_32()
						Size1 = (Size1 & 0xFFFF) - 32
						Size2 = (Size2 & 0xFFFF) - 32
						Size3 = (Size3 & 0xFFFF) - 32
						while f.get_position() + 16 <= Size1:
							
							if f.get_position() + 16 > f.get_len():
								break
								
							var floatframe = f.get_float()
							var framerate = f.get_float()
							var value = f.get_float()
							var unk01 = f.get_float()
							
							channel.append(Vector2(floatframe, value))
					elif flag == 0:
						default[j] = stream.get_float()
					channels.append(channel)
				
				var track = animation.add_track(Animation.TYPE_TRANSFORM)
				var bone_path = ".:" + str(bone_name)
				
				animation.track_set_path(track, NodePath(bone_path))
				
				for frame in range(int(FloatCount)+1):
					var position = Vector3()
					var rotation = Vector3()
					var scale = Vector3(1,1,1)
					
					for j in range(9):
						
						var prop = int(j / 3)
						var axis = j % 3
						
						var value = sample_channel(channels[j], frame, default[j])
						
						if prop == 0:
							position[axis] = value
							
						elif prop == 1:
							rotation[axis] = value
							
						elif prop == 2:
							scale[axis] = value
							
					var quaternion = Quat(rotation)
					
					animation.transform_track_insert_key(track, float(frame) / fps, position, quaternion, scale)
					
		return animation
		
func sample_channel(channel, frame, default_value):
	if channel.size() == 0:
		return default_value
		
	if channel.size() == 1:
		return channel[0].y
		
	if frame <= channel[0].x:
		return channel[0].y
		
	for i in range(channel.size() - 1):
		var a = channel[i]
		var b = channel[i + 1]
		
		if frame >= a.x and frame <= b.x:
			if a.x == b.x:
				return b.y
				
			var weight = (frame - a.x) / (b.x - a.x)
			
			return lerp(a.y, b.y, weight)
			
	return channel[channel.size() - 1].y
	
func import(source_file, save_path, options, platform_variants, gen_files):
	var f = File.new()
	f.open(source_file, File.READ)
	var animation = ani_importV2(f)
	f.close()
	
	return ResourceSaver.save(save_path + "." + get_save_extension(), animation)
	#return ResourceSaver.save(packed_scene, "%s.%s" % [save_path, get_save_extension()])
