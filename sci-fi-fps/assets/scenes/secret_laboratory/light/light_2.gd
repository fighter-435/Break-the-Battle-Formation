extends StaticBody3D
var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/light_2/256/body.tres")
			var black_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/light_2/256/black.tres")
			$light_body_001.set_surface_override_material(0,body_material)
			$light_body.set_surface_override_material(0,body_material)
			$light_body_002.set_surface_override_material(0,body_material)
			$light_black_001.set_surface_override_material(0,black_material)
			$light_black.set_surface_override_material(0,black_material)
		if UserData.texture_size_data==512:
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/light_2/512/body.tres")
			var black_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/light_2/512/black.tres")
			$light_body_001.set_surface_override_material(0,body_material)
			$light_body.set_surface_override_material(0,body_material)
			$light_body_002.set_surface_override_material(0,body_material)
			$light_black_001.set_surface_override_material(0,black_material)
			$light_black.set_surface_override_material(0,black_material)
		if UserData.texture_size_data==1024:
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/light_2/1024/body.tres")
			var black_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/light_2/1024/black.tres")
			$light_body_001.set_surface_override_material(0,body_material)
			$light_body.set_surface_override_material(0,body_material)
			$light_body_002.set_surface_override_material(0,body_material)
			$light_black_001.set_surface_override_material(0,black_material)
			$light_black.set_surface_override_material(0,black_material)
		ready_to_scene=true
