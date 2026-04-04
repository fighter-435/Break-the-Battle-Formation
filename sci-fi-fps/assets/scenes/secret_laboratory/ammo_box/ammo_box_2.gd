extends StaticBody3D

var supply_timer=0
var supply_wait_time=3

var ready_to_scene:bool=false

func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var ammo_box_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/ammo_box/256/ammo_box.tres")
			$RootNode/ammo_box.set_surface_override_material(0,ammo_box_material)
		if UserData.texture_size_data==512:
			var ammo_box_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/ammo_box/512/ammo_box.tres")
			$RootNode/ammo_box.set_surface_override_material(0,ammo_box_material)
		if UserData.texture_size_data==1024:
			var ammo_box_material:Resource=preload("res://assets/materials_prefab/maps/secret_laboratory/ammo_box/1024/ammo_box.tres")
			$RootNode/ammo_box.set_surface_override_material(0,ammo_box_material)
		ready_to_scene=true
	
	if supply_timer>=supply_wait_time:
		if $player_supply.has_overlapping_bodies():
			for players in $player_supply.get_overlapping_bodies():
				if players.has_method("supply_ammos"):
					players.supply_ammos()
					supply_timer=0
	else:
		supply_timer+=get_physics_process_delta_time()


	
