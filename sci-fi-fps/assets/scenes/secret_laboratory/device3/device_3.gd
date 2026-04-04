extends StaticBody3D
var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var inside_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/256/inside.tres")
			var head_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/256/head.tres")
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/256/body.tres")
			$dev3_body.set_surface_override_material(0,body_material)
			$dev3_head.set_surface_override_material(0,head_material)
			$dev3_inside_001.set_surface_override_material(0,inside_material)
			$dev3_inside.set_surface_override_material(0,inside_material)
		if UserData.texture_size_data==512:
			var inside_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/512/inside.tres")
			var head_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/512/head.tres")
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/512/body.tres")
			$dev3_body.set_surface_override_material(0,body_material)
			$dev3_head.set_surface_override_material(0,head_material)
			$dev3_inside_001.set_surface_override_material(0,inside_material)
			$dev3_inside.set_surface_override_material(0,inside_material)
		if UserData.texture_size_data==1024:
			var inside_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/1024/inside.tres")
			var head_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/1024/head.tres")
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_3/1024/body.tres")
			$dev3_body.set_surface_override_material(0,body_material)
			$dev3_head.set_surface_override_material(0,head_material)
			$dev3_inside_001.set_surface_override_material(0,inside_material)
			$dev3_inside.set_surface_override_material(0,inside_material)
		ready_to_scene=true
