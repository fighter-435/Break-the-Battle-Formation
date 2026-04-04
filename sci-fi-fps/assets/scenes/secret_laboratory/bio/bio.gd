extends Node3D
var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/bio/256/body.tres")
			var hand_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/bio/256/hand.tres")
			$body.set_surface_override_material(0,body_material)
			$hand1.set_surface_override_material(0,hand_material)
			$hand2.set_surface_override_material(0,hand_material)
			$hand3.set_surface_override_material(0,hand_material)
		if UserData.texture_size_data==512:
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/bio/512/body.tres")
			var hand_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/bio/512/hand.tres")
			$body.set_surface_override_material(0,body_material)
			$hand1.set_surface_override_material(0,hand_material)
			$hand2.set_surface_override_material(0,hand_material)
			$hand3.set_surface_override_material(0,hand_material)
		if UserData.texture_size_data==1024:
			var body_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/bio/1024/body.tres")
			var hand_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/bio/1024/hand.tres")
			$body.set_surface_override_material(0,body_material)
			$hand1.set_surface_override_material(0,hand_material)
			$hand2.set_surface_override_material(0,hand_material)
			$hand3.set_surface_override_material(0,hand_material)
		ready_to_scene=true
