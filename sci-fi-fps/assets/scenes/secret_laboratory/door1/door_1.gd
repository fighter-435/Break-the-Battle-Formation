extends StaticBody3D
var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var door1_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/256/door1.tres")
			var door2_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/256/door2.tres")
			var door3_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/256/door3.tres")
			var door4_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/256/door4.tres")
			$door.set_surface_override_material(0,door1_material)
			$door.set_surface_override_material(1,door2_material)
			$door.set_surface_override_material(2,door3_material)
			$door_001.set_surface_override_material(0,door4_material)
		if UserData.texture_size_data==512:
			var door1_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/512/door1.tres")
			var door2_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/512/door2.tres")
			var door3_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/512/door3.tres")
			var door4_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/512/door4.tres")
			$door.set_surface_override_material(0,door1_material)
			$door.set_surface_override_material(1,door2_material)
			$door.set_surface_override_material(2,door3_material)
			$door_001.set_surface_override_material(0,door4_material)
		if UserData.texture_size_data==1024:
			var door1_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/1024/door1.tres")
			var door2_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/1024/door2.tres")
			var door3_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/1024/door3.tres")
			var door4_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/door1/1024/door4.tres")
			$door.set_surface_override_material(0,door1_material)
			$door.set_surface_override_material(1,door2_material)
			$door.set_surface_override_material(2,door3_material)
			$door_001.set_surface_override_material(0,door4_material)
		ready_to_scene=true
