extends StaticBody3D
var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var glass_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_2/256/glass.tres")
			var d2_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_2/256/device2.tres")
			$device2.set_surface_override_material(0,d2_material)
			$glass_001.set_surface_override_material(0,glass_material)
			$glass.set_surface_override_material(0,glass_material)
		if UserData.texture_size_data==512:
			var glass_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_2/512/glass.tres")
			var d2_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_2/512/device2.tres")
			$device2.set_surface_override_material(0,d2_material)
			$glass_001.set_surface_override_material(0,glass_material)
			$glass.set_surface_override_material(0,glass_material)
		if UserData.texture_size_data==1024:
			var glass_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_2/1024/glass.tres")
			var d2_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/device_2/1024/device2.tres")
			$device2.set_surface_override_material(0,d2_material)
			$glass_001.set_surface_override_material(0,glass_material)
			$glass.set_surface_override_material(0,glass_material)
		ready_to_scene=true
