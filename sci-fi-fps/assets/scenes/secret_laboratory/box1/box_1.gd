extends StaticBody3D
var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var light_black:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/box_1/256/light_black.tres")
			var box:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/box_1/256/box.tres")
			$box_001.set_surface_override_material(0,box)
			$box.set_surface_override_material(0,box)
			$light_001.set_surface_override_material(0,light_black)
			$light_002.set_surface_override_material(0,light_black)
			$light_003.set_surface_override_material(0,light_black)
			$light.set_surface_override_material(0,light_black)
		if UserData.texture_size_data==512:
			var light_black:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/box_1/512/light_black.tres")
			var box:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/box_1/512/box.tres")
			$box_001.set_surface_override_material(0,box)
			$box.set_surface_override_material(0,box)
			$light_001.set_surface_override_material(0,light_black)
			$light_002.set_surface_override_material(0,light_black)
			$light_003.set_surface_override_material(0,light_black)
			$light.set_surface_override_material(0,light_black)
		if UserData.texture_size_data==1024:
			var light_black:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/box_1/1024/light_black.tres")
			var box:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/box_1/1024/box.tres")
			$box_001.set_surface_override_material(0,box)
			$box.set_surface_override_material(0,box)
			$light_001.set_surface_override_material(0,light_black)
			$light_002.set_surface_override_material(0,light_black)
			$light_003.set_surface_override_material(0,light_black)
			$light.set_surface_override_material(0,light_black)
		ready_to_scene=true
