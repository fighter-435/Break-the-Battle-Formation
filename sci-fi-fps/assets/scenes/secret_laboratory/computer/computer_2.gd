extends StaticBody3D
var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var computer_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/256/computer.tres")
			var keyboard_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/256/keyboard.tres")
			var keyboard_keys_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/256/keyboard_keys.tres")
			$computer_001.set_surface_override_material(0,computer_material)
			$computer_002.set_surface_override_material(0,computer_material)
			$computer_003.set_surface_override_material(0,computer_material)
			$keyboard.set_surface_override_material(0,keyboard_material)
			$keyboard.set_surface_override_material(1,keyboard_keys_material)
			$computer.set_surface_override_material(0,computer_material)
		if UserData.texture_size_data==512:
			var computer_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/512/computer.tres")
			var keyboard_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/512/keyboard.tres")
			var keyboard_keys_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/512/keyboard_keys.tres")
			$computer_001.set_surface_override_material(0,computer_material)
			$computer_002.set_surface_override_material(0,computer_material)
			$computer_003.set_surface_override_material(0,computer_material)
			$keyboard.set_surface_override_material(0,keyboard_material)
			$keyboard.set_surface_override_material(1,keyboard_keys_material)
			$computer.set_surface_override_material(0,computer_material)
		if UserData.texture_size_data==1024:
			var computer_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/1024/computer.tres")
			var keyboard_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/1024/keyboard.tres")
			var keyboard_keys_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/computer_2/1024/keyboard_keys.tres")
			$computer_001.set_surface_override_material(0,computer_material)
			$computer_002.set_surface_override_material(0,computer_material)
			$computer_003.set_surface_override_material(0,computer_material)
			$keyboard.set_surface_override_material(0,keyboard_material)
			$keyboard.set_surface_override_material(1,keyboard_keys_material)
			$computer.set_surface_override_material(0,computer_material)
		ready_to_scene=true
