tool
extends Resource
class_name light_types

#found in the ps2 executable to do with LGT

export(int, "Ambient", "Spot", "Point", "Directional") var light_type = 0
export(int) var Spot_light
export(int) var Point_light
export(int) var Directional_light

export(Vector3) var position = Vector3.ZERO
export(Color) var light_rgba = Color8(0,0,0,0)
export(float) var light_intensity = 0
export(float) var light_decay_rate = 0
