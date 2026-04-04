extends StaticBody3D

var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var leg_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/256/device1_leg.tres")
			var head_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/256/device1_head.tres")
			var glass_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/256/device1_glass.tres")
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/256/device1_body.tres")
			$device1_body_001.set_surface_override_material(0,body_material)
			$device1_body.set_surface_override_material(0,body_material)
			$glass.set_surface_override_material(0,glass_material)
			$device1_head.set_surface_override_material(0,head_material)
			$device1_leg_001.set_surface_override_material(0,leg_material)
			$device1_leg.set_surface_override_material(0,leg_material)
		if UserData.texture_size_data==512:
			var leg_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/512/device1_leg.tres")
			var head_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/512/device1_head.tres")
			var glass_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/512/device1_glass.tres")
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/512/device1_body.tres")
			$device1_body_001.set_surface_override_material(0,body_material)
			$device1_body.set_surface_override_material(0,body_material)
			$glass.set_surface_override_material(0,glass_material)
			$device1_head.set_surface_override_material(0,head_material)
			$device1_leg_001.set_surface_override_material(0,leg_material)
			$device1_leg.set_surface_override_material(0,leg_material)
		if UserData.texture_size_data==1024:
			var leg_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/1024/device1_leg.tres")
			var head_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/1024/device1_head.tres")
			var glass_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/1024/device1_glass.tres")
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_1/1024/device1_body.tres")
			$device1_body_001.set_surface_override_material(0,body_material)
			$device1_body.set_surface_override_material(0,body_material)
			$glass.set_surface_override_material(0,glass_material)
			$device1_head.set_surface_override_material(0,head_material)
			$device1_leg_001.set_surface_override_material(0,leg_material)
			$device1_leg.set_surface_override_material(0,leg_material)
		ready_to_scene=true
