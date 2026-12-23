tool
extends EditorImportPlugin
class_name ghg_model_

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

func unsigned16_to_signed16(value):
	value &= 0xFFFF
	if value & 0x8000:
		value -= 0x10000
	return value
	
func unsigned8_to_signed8(value):
	if value >= 128:
		return value - 256
	return value
	
func read_matrix(f):
	var matrix = PoolRealArray()
	for i in range(16):
		matrix.append(f.get_float())
	return matrix
	
func create_skeleton(root, bone_names, bone_matrices, parent_ids):
	var skel = Skeleton.new()
	skel.name = "GHG Skeleton"
	root.add_child(skel)
	skel.owner = root
	
	for i in range(bone_names.size()):
		skel.add_bone(bone_names[i])
		
	for i in range(bone_names.size()):
		var parentid = parent_ids[i]
		
		if parentid >= 0 and parentid < bone_names.size():
			if parentid != i:
				skel.set_bone_parent(i, parentid)
		skel.set_bone_rest(i, bone_matrices[i])
		
	return skel
	
func matrix_to_transform(m):
	var basis = Basis(
		Vector3(m[0],m[4],m[8]),
		Vector3(m[1],m[5],m[9]),
		Vector3(m[2],m[6],m[10]))
		
	var origin = Vector3(m[3], m[7], m[11])
	
	return Transform(basis, origin)

func get_importer_name():
	return "ghg"
	
func get_visible_name():
	return "Finding Nemo GHG"
	
func get_recognized_extensions():
	return ["ghg"]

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
	
func read_ghgV1(f:File):
	
	var root = Spatial.new()
	root.name = "GHG Characters"
	
	var vertices = PoolVector3Array()
	var normals = PoolVector3Array()
	var faces = PoolIntArray()
	var uvs = PoolVector2Array()
	var vcols = PoolColorArray()
	
	
	var matrixes=[]
	
	var bone_names = []
	
	var parent_ids = []
	
	var fa=-1
	var fb=0
	var fc=1
	
	
	f.seek(0)
	var FileSize = f.get_32()
	var reserved = f.get_32()
	var texturecount = f.get_32()
	var textureentrysize1 = f.get_32()
	var materialcount = f.get_32()
	var materialentrysize1 = f.get_32()
	var bonecount = f.get_32()
	var objbonesize1 = f.get_32()
	var cachematrixsize1 = f.get_32()
	var matrixsize1 = f.get_32()
	var boneindextable = f.get_32()
	var boneindextablesize1 = f.get_32()
	var namedtableentrysize1 = f.get_32()
	var namedtablelength = f.get_32()
	var count1 = f.get_32()
	var countsize1 = f.get_32()
	var count2 = f.get_32()
	var countsize2 = f.get_32()
	var defaultlayercount1 = f.get_32()
	var defaultlayerentrysize1 = f.get_32()
	var vertexreference1 = f.get_32()
	var radius = f.get_float()
	var unk01 = f.get_float()
	var minx = f.get_float()
	var miny = f.get_float()
	var minz = f.get_float()
	var maxx = f.get_float()
	var maxy = f.get_float()
	var maxz = f.get_float()
	var cx = f.get_float()
	var cy = f.get_float()
	var cz = f.get_float()
	var size1 = f.get_32()
	var floatcount = f.get_float()
	var uvanimcount = f.get_32()
	var uvanimsize1 = f.get_32()
	if texturecount == int(0):
		f.seek(textureentrysize1)
		var matentrysizelist1 = f.get_32()
		f.seek(matentrysizelist1)
		if materialcount == int(0):
			pass
		elif materialcount == int(1):
			for i in range(materialcount):
				f.seek(f.get_position()+288)
				var matFlg = f.get_32()
				var RNDRSTREAMrs = f.get_32()
				f.seek(f.get_position()+28)
				var AnimatedRed = f.get_32()
				var AnimatedGreen = f.get_32()
				var AnimatedBlue = f.get_32()
				f.seek(f.get_position()+4)
				var matFlg2 = f.get_32()
				f.seek(f.get_position()+4)
				var VARIPTR = f.get_32()
				var snext = f.get_32()
				var slast = f.get_32()
				var next1 = f.get_32()
				var attrib = f.get_float()
				var matFlg3 = f.get_32()
				var ambientR = f.get_float()
				var ambientG = f.get_float()
				var ambientB = f.get_float()
				var diffuseR = f.get_float()
				var diffuseG = f.get_float()
				var diffuseB = f.get_float()
				var fx1 = f.get_float()
				var fx2 = f.get_float()
				var fx3 = f.get_float()
				var fx4 = f.get_float()
				var power = f.get_float()
				var allpha = f.get_float()
				var tid = f.get_32()
				var mid = f.get_32()
				var k = f.get_16()
				var L = f.get_8()
				var uvanmmode = f.get_8()
				var du = f.get_float()
				var dv = f.get_float()
				var su = f.get_float()
				var sv = f.get_float()
				var multi_next = f.get_32()
				var contt = f.get_8()
				var fxid = f.get_8()
				var specialid = f.get_8()
				var pad01 = f.get_8()
				var pad02 = f.get_8()
				var pad03 = f.get_8()
				var pad04 = f.get_8()
				var pad05 = f.get_8()
				var pad06 = f.get_8()
				var pad07 = f.get_8()
				var pad08 = f.get_8()
				var pad09 = f.get_8()
			f.seek(objbonesize1)
			for i in range(bonecount):
				read_matrix(f)
				var translation_x = f.get_float()
				var translation_y = f.get_float()
				var translation_z = f.get_float()
				var start_name = f.get_32()
				var parentid = unsigned8_to_signed8(f.get_8())
				parent_ids.append(parentid)
				f.seek(f.get_position()+14)
			f.seek(matrixsize1)
			for i in range(bonecount):
				var matrix1 = read_matrix(f)
				matrixes.append(matrix_to_transform(matrix1))
				bone_names.append("" + str(i))
				
			var skeleton = create_skeleton(root, bone_names, matrixes, parent_ids)
			skeleton.localize_rests()
			f.seek(0)
			while f.get_position() < f.get_len():
				var Chunk = f.get_32()
				if Chunk == int(16777475):
					f.get_16()
					var stripCount = f.get_8()
					var flag = f.get_8()
					if flag == int(108):
						for j in range(stripCount):
							var vx = f.get_float()
							var vy = f.get_float()
							var vz = f.get_float()
							var faceon = f.get_8()
							var valueon = f.get_8()
							var nz = unsigned16_to_signed16(f.get_16())
							nz = float(nz) / 4096.0
							vertices.append(Vector3(vx,vy,-vz))
							normals.append(Vector3(0,0,nz))
							fa+=1
							fb+=1
							fc+=1
							var type4 = faceon==0
							if type4:
								faces.append_array([j+j+faceon-faceon-1+fa-j-j-1,j-j+faceon-faceon+1+fb-2-1,j+faceon-faceon+fc-j+2-4])
								
						var offset1a = f.get_16()
						if offset1a == int(1):
							f.get_32()
							var uvcount = f.get_8()
							var uvflg1 = f.get_8()
							if uvflg1 == int(109):
								for i in range(uvcount):
									var uvx = unsigned16_to_signed16(f.get_16())
									var uvy = unsigned16_to_signed16(f.get_16())
									uvx = float(uvx) / 4096.0
									uvy = float(uvy) / 4096.0
									f.get_32()
									uvs.append(Vector2(uvx,-uvy))
								var offset1d = f.get_16()
								if offset1d == int(0):
									f.get_32()
									var vcolcount = f.get_8()
									var vcolflg1 = f.get_8()
									if vcolflg1 == int(110):
										for i in range(vcolcount):
											var r = float(f.get_8()) / 127.0
											var g = float(f.get_8()) / 127.0
											var b = float(f.get_8()) / 127.0
											var a = float(f.get_8()) / 127.0
											vcols.append(Color(r,g,b,a))
								elif offset1d == int(49157):
									var vcolcount = f.get_8()
									var vcolflg1 = f.get_8()
									if vcolflg1 == int(110):
										for i in range(vcolcount):
											var r = float(f.get_8()) / 127.0
											var g = float(f.get_8()) / 127.0
											var b = float(f.get_8()) / 127.0
											var a = float(f.get_8()) / 127.0
											vcols.append(Color(r,g,b,a))
							elif uvflg1 == int(101):
								for i in range(uvcount):
									var uvx = unsigned16_to_signed16(f.get_16())
									var uvy = unsigned16_to_signed16(f.get_16())
									uvx = float(uvx) / 4096.0
									uvy = float(uvy) / 4096.0
									uvs.append(Vector2(uvx,-uvy))
								var offset1e = f.get_16()
								if offset1e == int(0):
									f.get_32()
									var vcolcount = f.get_8()
									var vcolflg1 = f.get_8()
									if vcolflg1 == int(110):
										for i in range(vcolcount):
											var r = float(f.get_8()) / 127.0
											var g = float(f.get_8()) / 127.0
											var b = float(f.get_8()) / 127.0
											var a = float(f.get_8()) / 127.0
											vcols.append(Color(r,g,b,a))
								elif offset1e == int(49157):
									var vcolcount = f.get_8()
									var vcolflg1 = f.get_8()
									if vcolflg1 == int(110):
										for i in range(vcolcount):
											var r = float(f.get_8()) / 127.0
											var g = float(f.get_8()) / 127.0
											var b = float(f.get_8()) / 127.0
											var a = float(f.get_8()) / 127.0
											vcols.append(Color(r,g,b,a))
						elif offset1a == int(32772):
							var uvcount = f.get_8()
							var uvflg1 = f.get_8()
							if uvflg1 == int(109):
								for i in range(uvcount):
									var uvx = unsigned16_to_signed16(f.get_16())
									var uvy = unsigned16_to_signed16(f.get_16())
									uvx = float(uvx) / 4096.0
									uvy = float(uvy) / 4096.0
									f.get_32()
									uvs.append(Vector2(uvx,-uvy))
								var offset1c = f.get_16()
								if offset1c == int(0):
									f.get_32()
									var vcolcount = f.get_8()
									var vcolflg1 = f.get_8()
									if vcolflg1 == int(110):
										for i in range(vcolcount):
											var r = float(f.get_8()) / 127.0
											var g = float(f.get_8()) / 127.0
											var b = float(f.get_8()) / 127.0
											var a = float(f.get_8()) / 127.0
											vcols.append(Color(r,g,b,a))
								elif offset1c == int(49157):
									var vcolcount = f.get_8()
									var vcolflg1 = f.get_8()
									if vcolflg1 == int(110):
										for i in range(vcolcount):
											var r = float(f.get_8()) / 127.0
											var g = float(f.get_8()) / 127.0
											var b = float(f.get_8()) / 127.0
											var a = float(f.get_8()) / 127.0
											vcols.append(Color(r,g,b,a))
							elif uvflg1 == int(101):
								for i in range(uvcount):
									var uvx = unsigned16_to_signed16(f.get_16())
									var uvy = unsigned16_to_signed16(f.get_16())
									uvx = float(uvx) / 4096.0
									uvy = float(uvy) / 4096.0
									uvs.append(Vector2(uvx,-uvy))
								var offset1b = f.get_16()
								if offset1b == int(0):
									f.get_32()
									var vcolcount = f.get_8()
									var vcolflg1 = f.get_8()
									if vcolflg1 == int(110):
										for i in range(vcolcount):
											var r = float(f.get_8()) / 127.0
											var g = float(f.get_8()) / 127.0
											var b = float(f.get_8()) / 127.0
											var a = float(f.get_8()) / 127.0
											vcols.append(Color(r,g,b,a))
								elif offset1b == int(49157):
									var vcolcount = f.get_8()
									var vcolflg1 = f.get_8()
									if vcolflg1 == int(110):
										for i in range(vcolcount):
											var r = float(f.get_8()) / 127.0
											var g = float(f.get_8()) / 127.0
											var b = float(f.get_8()) / 127.0
											var a = float(f.get_8()) / 127.0
											vcols.append(Color(r,g,b,a))
						elif offset1a == int(0):
							f.get_32()
							var vcolcount = f.get_8()
							var vcolflg1 = f.get_8()
							if vcolflg1 == int(110):
								for i in range(vcolcount):
									var r = float(f.get_8()) / 127.0
									var g = float(f.get_8()) / 127.0
									var b = float(f.get_8()) / 127.0
									var a = float(f.get_8()) / 127.0
									vcols.append(Color(r,g,b,a))
						elif offset1a == int(49157):
							var vcolcount = f.get_8()
							var vcolflg1 = f.get_8()
							if vcolflg1 == int(110):
								for i in range(vcolcount):
									var r = float(f.get_8()) / 127.0
									var g = float(f.get_8()) / 127.0
									var b = float(f.get_8()) / 127.0
									var a = float(f.get_8()) / 127.0
									vcols.append(Color(r,g,b,a))
						elif offset1a == int(257):
							f.get_16()
							var offset1End = f.get_32()
							if offset1End == int(335545088):
								pass
							
									
									
	var mesh = ArrayMesh.new()
	var arrays=[]
	arrays.resize(Mesh.ARRAY_MAX)
	
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_INDEX] = faces
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	if vcols.size() == vertices.size():
		arrays[Mesh.ARRAY_COLOR] = vcols
	
	if vertices.size() > 0 and faces.size() > 0:
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		
	var meshinstance = MeshInstance.new()
	meshinstance.name = "GHG Mesh 0x03010001"
	meshinstance.mesh = mesh
	
	var mat = SpatialMaterial.new()
	mat.params_cull_mode = SpatialMaterial.CULL_DISABLED
	mat.vertex_color_use_as_albedo = true
	mat.vertex_color_is_srgb = false
	mat.flags_transparent = true
	meshinstance.material_override = mat
	
	root.add_child(meshinstance)
	meshinstance.owner = root
	
	var scene = PackedScene.new()
	var err = scene.pack(root)
	root.free()
	
	return scene					
						
	
	
func import(source_file, save_path, options, platform_variants, gen_files):
	
	var f = File.new()
	f.open(source_file, File.READ)
	var ghg = read_ghgV1(f)
	f.close()
	
	return ResourceSaver.save(save_path + "." + get_save_extension(), ghg)
