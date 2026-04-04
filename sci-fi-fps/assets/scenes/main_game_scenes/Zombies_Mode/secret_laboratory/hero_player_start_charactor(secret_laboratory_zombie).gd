extends Node3D
@onready var scene_root:Node=$".."
var user_name:String=UserData.user_name_data
var current_player_type:String=""

var player_into_bool:bool=false
var player_into_n:int=0
func _ready() -> void:
	team_select_node.visible=false
func instance_player(human_pos):
	if scene_root.mode=="zombie":
		var player_new:Resource=preload("res://assets/player/prefab/hero_player_3rd.tscn")
		var pn:Node=player_new.instantiate()
		pn.charactor_color=["white","blue","red"].pick_random()
		pn.player_point_id=1
		pn.user_name=user_name
		pn.player_health=100
		pn.view_mode_player=0
		pn.player_type=current_player_type
		pn.first_ready=true
		scene_root.user_player_point.add_child(pn)
		pn.control_lock=true
		pn.start_game_ui_event()
		
		
		pn.global_position=human_pos.global_position
		pn.global_rotation_degrees=human_pos.global_rotation_degrees
		scene_root.user_player=pn
		
		scene_root.players_name.append(pn.user_name)
		
		scene_root.game_start=true



@onready var team_select_node:Node=$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/HBoxContainer_team
func _on_class_1_gui_input(event: InputEvent) -> void:
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			if event is InputEventMouseButton and event.pressed:
					match event.button_index:
						MOUSE_BUTTON_LEFT:
							current_player_type="rifle_man"
							team_select_node.visible=true

func _on_class_2_gui_input(event: InputEvent) -> void:
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			if event is InputEventMouseButton and event.pressed:
					match event.button_index:
						MOUSE_BUTTON_LEFT:
							current_player_type="smg_man"
							team_select_node.visible=true

func _on_class_3_gui_input(event: InputEvent) -> void:
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			if event is InputEventMouseButton and event.pressed:
					match event.button_index:
						MOUSE_BUTTON_LEFT:
							current_player_type="shotgun_man"
							team_select_node.visible=true

func _on_class_4_gui_input(event: InputEvent) -> void:
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			if event is InputEventMouseButton and event.pressed:
					match event.button_index:
						MOUSE_BUTTON_LEFT:
							current_player_type="sniper_man"
							team_select_node.visible=true

func _on_class_5_gui_input(event: InputEvent) -> void:
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			if event is InputEventMouseButton and event.pressed:
					match event.button_index:
						MOUSE_BUTTON_LEFT:
							current_player_type="machine_gun_man"
							team_select_node.visible=true

func on_class1_joy_input():
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			current_player_type="rifle_man"
			team_select_node.visible=true
func on_class2_joy_input():
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			current_player_type="smg_man"
			team_select_node.visible=true
func on_class3_joy_input():
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			current_player_type="shotgun_man"
			team_select_node.visible=true
func on_class4_joy_input():
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			current_player_type="sniper_man"
			team_select_node.visible=true
func on_class5_joy_input():
	if $CanvasLayer.visible==true:
		if $CanvasLayer/weapons_change_class.visible==true:
			current_player_type="machine_gun_man"
			team_select_node.visible=true

func player_into_scene():
		if player_into_n==0:
			instance_player(scene_root.user_player_point)
			player_into_bool=false
			return

var player_into_timer:float=0
func _physics_process(delta: float) -> void:
	if Main_Menu_Global.xbox_input_mode:
		joy_change_weapon_class()
	#print(player_into_n)
	if player_into_bool==true:
		player_into_scene()
	if current_player_type=="rifle_man":
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(0,0.7,0.9)
		if class2_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		if class3_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		if class4_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		if class5_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
	if current_player_type=="smg_man":
		if class1_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(0,0.7,0.9)
		if class3_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		if class4_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		if class5_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
	if current_player_type=="shotgun_man":
		if class1_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		if class2_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(0,0.7,0.9)
		if class4_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		if class5_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
	if current_player_type=="sniper_man":
		if class1_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		if class2_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		if class3_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(0,0.7,0.9)
		if class5_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
	if current_player_type=="machine_gun_man":
		if class1_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		if class2_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		if class3_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		if class4_enter_bool==false:
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(0,0.7,0.9)

#weapon_class
var class1_enter_bool:bool=false
var class2_enter_bool:bool=false
var class3_enter_bool:bool=false
var class4_enter_bool:bool=false
var class5_enter_bool:bool=false
func _on_class_1_mouse_entered() -> void:
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(0,0.7,0.9)
		class1_enter_bool=true
		class2_enter_bool=false
		class3_enter_bool=false
		class4_enter_bool=false
		class5_enter_bool=false


func _on_class_1_mouse_exited() -> void:
	if $CanvasLayer.visible==true:
		if current_player_type!="rifle_man":
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		class1_enter_bool=false


func _on_class_2_mouse_entered() -> void:
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(0,0.7,0.9)
		class1_enter_bool=false
		class2_enter_bool=true
		class3_enter_bool=false
		class4_enter_bool=false
		class5_enter_bool=false

func _on_class_2_mouse_exited() -> void:
	if $CanvasLayer.visible==true:
		if current_player_type!="smg_man":
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		class2_enter_bool=false


func _on_class_3_mouse_entered() -> void:
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(0,0.7,0.9)
		class1_enter_bool=false
		class2_enter_bool=false
		class3_enter_bool=true
		class4_enter_bool=false
		class5_enter_bool=false

func _on_class_3_mouse_exited() -> void:
	if $CanvasLayer.visible==true:
		if current_player_type!="shotgun_man":
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		class3_enter_bool=false


func _on_class_4_mouse_entered() -> void:
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(0,0.7,0.9)
		class1_enter_bool=false
		class2_enter_bool=false
		class3_enter_bool=false
		class4_enter_bool=true
		class5_enter_bool=false

func _on_class_4_mouse_exited() -> void:
	if $CanvasLayer.visible==true:
		if current_player_type!="sniper_man":
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		class4_enter_bool=false


func _on_class_5_mouse_entered() -> void:
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(0,0.7,0.9)
		class1_enter_bool=false
		class2_enter_bool=false
		class3_enter_bool=false
		class4_enter_bool=false
		class5_enter_bool=true

func _on_class_5_mouse_exited() -> void:
	if $CanvasLayer.visible==true:
		if current_player_type!="machine_gun_man":
			$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
		class5_enter_bool=false

func on_class_1_joy():
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(0,0.7,0.9)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
		class1_enter_bool=true
		class2_enter_bool=false
		class3_enter_bool=false
		class4_enter_bool=false
		class5_enter_bool=false
func on_class_2_joy():
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(0,0.7,0.9)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
		class1_enter_bool=false
		class2_enter_bool=true
		class3_enter_bool=false
		class4_enter_bool=false
		class5_enter_bool=false
func on_class_3_joy():
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(0,0.7,0.9)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
		class1_enter_bool=false
		class2_enter_bool=false
		class3_enter_bool=true
		class4_enter_bool=false
		class5_enter_bool=false
func on_class_4_joy():
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(0,0.7,0.9)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(1,1,1,1)
		class1_enter_bool=false
		class2_enter_bool=false
		class3_enter_bool=false
		class4_enter_bool=true
		class5_enter_bool=false
func on_class_5_joy():
	if $CanvasLayer.visible==true:
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class1.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class2.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class3.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class4.modulate=Color(1,1,1,1)
		$CanvasLayer/weapons_change_class/MarginContainer/VBoxContainer/class5.modulate=Color(0,0.7,0.9)
		class1_enter_bool=false
		class2_enter_bool=false
		class3_enter_bool=false
		class4_enter_bool=false
		class5_enter_bool=true
#weapon_class





@onready var environment_secret_laboratory=preload("res://assets/scenes/secret_laboratory/secret_laboratory.tres")
func _on_button_start_dark_button_down() -> void:
	environment_secret_laboratory.adjustment_brightness=0.5
	if current_player_type=="rifle_man":
		UserData.favorite_data_rifle+=1
	if current_player_type=="smg_man":
		UserData.favorite_data_smg+=1
	if current_player_type=="sniper_man":
		UserData.favorite_data_sniper+=1
	if current_player_type=="shotgun_man":
		UserData.favorite_data_shotgun+=1
	if current_player_type=="machine_gun_man":
		UserData.favorite_data_machine_gun+=1
	if $CanvasLayer.visible==true:
		if team_select_node.visible==true:
			scene_root.player_ready=true
			$CanvasLayer.visible=false
			$Camera3D.current=false
			player_into_bool=true


func _on_button_start_light_button_down() -> void:
	environment_secret_laboratory.adjustment_brightness=2
	if current_player_type=="rifle_man":
		UserData.favorite_data_rifle+=1
	if current_player_type=="smg_man":
		UserData.favorite_data_smg+=1
	if current_player_type=="sniper_man":
		UserData.favorite_data_sniper+=1
	if current_player_type=="shotgun_man":
		UserData.favorite_data_shotgun+=1
	if current_player_type=="machine_gun_man":
		UserData.favorite_data_machine_gun+=1
	if $CanvasLayer.visible==true:
		if team_select_node.visible==true:
			scene_root.player_ready=true
			$CanvasLayer.visible=false
			$Camera3D.current=false
			player_into_bool=true

func joy_dark():
	environment_secret_laboratory.adjustment_brightness=0.5
	if current_player_type=="rifle_man":
		UserData.favorite_data_rifle+=1
	if current_player_type=="smg_man":
		UserData.favorite_data_smg+=1
	if current_player_type=="sniper_man":
		UserData.favorite_data_sniper+=1
	if current_player_type=="shotgun_man":
		UserData.favorite_data_shotgun+=1
	if current_player_type=="machine_gun_man":
		UserData.favorite_data_machine_gun+=1
	if $CanvasLayer.visible==true:
		if team_select_node.visible==true:
			scene_root.player_ready=true
			$CanvasLayer.visible=false
			$Camera3D.current=false
			player_into_bool=true
func joy_light():
	environment_secret_laboratory.adjustment_brightness=2
	if current_player_type=="rifle_man":
		UserData.favorite_data_rifle+=1
	if current_player_type=="smg_man":
		UserData.favorite_data_smg+=1
	if current_player_type=="sniper_man":
		UserData.favorite_data_sniper+=1
	if current_player_type=="shotgun_man":
		UserData.favorite_data_shotgun+=1
	if current_player_type=="machine_gun_man":
		UserData.favorite_data_machine_gun+=1
	if $CanvasLayer.visible==true:
		if team_select_node.visible==true:
			scene_root.player_ready=true
			$CanvasLayer.visible=false
			$Camera3D.current=false
			player_into_bool=true

var joy_class_id=1
var joy_change_lock=false
func joy_change_weapon_class():
	if team_select_node.visible==true:
		if Input.is_action_just_pressed("change_weapon_class"):
			#blue_team
			joy_dark()
		if Input.is_action_just_pressed("sword_attack"):
			#red_team
			joy_light()
	if Input.is_action_just_pressed("jump"):
		if joy_class_id==1:
			on_class1_joy_input()
		elif joy_class_id==2:
			on_class2_joy_input()
		elif joy_class_id==3:
			on_class3_joy_input()
		elif joy_class_id==4:
			on_class4_joy_input()
		elif joy_class_id==5:
			on_class5_joy_input()
	if Input.is_action_just_pressed("change_weapon_xbox"):
		if joy_class_id<5:
			joy_class_id+=1
			joy_change_lock=true
		else:
			joy_class_id=1
			joy_change_lock=true
	if joy_class_id==1:
		on_class_1_joy()
	elif joy_class_id==2:
		on_class_2_joy()
	elif joy_class_id==3:
		on_class_3_joy()
	elif joy_class_id==4:
		on_class_4_joy()
	elif joy_class_id==5:
		on_class_5_joy()
