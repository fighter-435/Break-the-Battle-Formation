extends Area3D
@onready var scene_root:Node=$"../../.."
@onready var agent_node:Node=$NavigationAgent3D
var control_lock:bool=true

var zombie_move_state:String
var zombie_idle_state:String

@onready var animation_tree_node=$zombie1/AnimationPlayer/AnimationTree
var idle_state_play_node=null
var walk_state_play_node=null



var murderer:Node=null

var user_name="zomxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"

func _ready() -> void:
	var zms=["walk1","walk2","run"].pick_random()
	if zms=="walk1":
		zombie_move_state="walk1"
	elif zms=="walk2":
		zombie_move_state="walk2"
	elif zms=="run":
		zombie_move_state="run"
	
	var zis=["idle1","idle2"].pick_random()
	if zis=="idle1":
		zombie_idle_state="idle1"
	elif zis=="idle2":
		zombie_idle_state="idle2"
	
	idle_state_play_node=animation_tree_node["parameters/move/0/playback"]
	walk_state_play_node=animation_tree_node["parameters/move/1/playback"]




var move_speed:float=2
var move_speed_main:float=2
var run_speed:float=5
var rotate_speed:float=100

var ready_to_scene:bool=false
func _physics_process(delta: float) -> void:
	if ready_to_scene==false:
		if UserData.texture_size_data==256:
			var body:Resource=preload("res://assets/materials_prefab/zombie1/256/body.tres")
			var eyes:Resource=preload("res://assets/materials_prefab/zombie1/256/eyes.tres")
			$"zombie1/Armature/Skeleton3D/test-male_generic".set_surface_override_material(0,body)
			$"zombie1/Armature/Skeleton3D/test-low_poly".set_surface_override_material(0,eyes)
		if UserData.texture_size_data==512:
			var body:Resource=preload("res://assets/materials_prefab/zombie1/512/body.tres")
			var eyes:Resource=preload("res://assets/materials_prefab/zombie1/512/eyes.tres")
			$"zombie1/Armature/Skeleton3D/test-male_generic".set_surface_override_material(0,body)
			$"zombie1/Armature/Skeleton3D/test-low_poly".set_surface_override_material(0,eyes)
		if UserData.texture_size_data==1024:
			var body:Resource=preload("res://assets/materials_prefab/zombie1/1024/body.tres")
			var eyes:Resource=preload("res://assets/materials_prefab/zombie1/1024/eyes.tres")
			$"zombie1/Armature/Skeleton3D/test-male_generic".set_surface_override_material(0,body)
			$"zombie1/Armature/Skeleton3D/test-low_poly".set_surface_override_material(0,eyes)
		ready_to_scene=true
	
	
	zombie_move()
	zombie_die()
	zombie_attack()

@onready var ai_look_node:Node=$rot_node#控制摇臂用的
@onready var ai_look_x:Node=$rot_node_x
var battle_state:bool=false
var move_target=Vector3()

func zombie_move():
	if control_lock:
			if scene_root.user_player!=null:
				if scene_root.user_player.player_die==false:
					if scene_root.game_start:
						
						if zombie_idle_state=="idle1":
							if idle_state_play_node.get_current_node()!="idle_1":
								idle_state_play_node.travel("idle_1")
						elif zombie_idle_state=="idle2":
							if idle_state_play_node.get_current_node()!="idle":
								idle_state_play_node.travel("idle")
			
						if zombie_move_state=="walk1":
							if walk_state_play_node.get_current_node()!="walk":
								walk_state_play_node.travel("walk")
						elif zombie_move_state=="walk2":
							if walk_state_play_node.get_current_node()!="walking":
								walk_state_play_node.travel("walking")
						
						if player_die==false:
							if animation_tree_node["parameters/attack1/active"]==false&&animation_tree_node["parameters/attack2/active"]==false:
								if zombie_move_state=="walk1"||zombie_move_state=="walk2":
									animation_tree_node["parameters/move/blend_position"]=Vector2(animation_tree_node["parameters/move/blend_position"],0).lerp(Vector2(0,0),0.1).x
									move_speed=move_speed_main
									rotate_speed=100
								elif zombie_move_state=="run":
									animation_tree_node["parameters/move/blend_position"]=Vector2(animation_tree_node["parameters/move/blend_position"],0).lerp(Vector2(1,0),0.1).x
									move_speed=run_speed
									rotate_speed=100
							else:
								move_speed=0
								animation_tree_node["parameters/move/blend_position"]=Vector2(animation_tree_node["parameters/move/blend_position"],0).lerp(Vector2(-1,0),0.1).x
						
							if agent_node.is_navigation_finished():
								return
							var current_agent_position:Vector3=global_position
							var next_path_position:Vector3=agent_node.get_next_path_position()
							self.global_position=current_agent_position.move_toward(next_path_position,move_speed*get_physics_process_delta_time())
						
						
							if battle_state==false:
								if scene_root.user_player.global_position.distance_to(self.global_position)>min_dis:
									ai_look_node.look_at(Vector3(next_path_position.x,ai_look_node.global_position.y,next_path_position.z),Vector3.UP,true)
									ai_look_x.rotation_degrees.y=ai_look_node.rotation_degrees.y
								elif scene_root.user_player.global_position.distance_to(self.global_position)<=min_dis:
									ai_look_node.look_at(scene_root.user_player.global_position,Vector3.UP,true)
									ai_look_x.rotation_degrees.y=ai_look_node.rotation_degrees.y
							
							if abs($zombie1.rotation_degrees.y-ai_look_x.rotation_degrees.y)<=5:
								$zombie1.rotation_degrees.y=ai_look_x.rotation_degrees.y
							else:
								if $zombie1.rotation_degrees.y-ai_look_x.rotation_degrees.y>0:
									if  $zombie1.rotation_degrees.y-ai_look_x.rotation_degrees.y<=180:
										$zombie1.rotation_degrees.y-=rotate_speed*get_physics_process_delta_time()
									elif $zombie1.rotation_degrees.y-ai_look_x.rotation_degrees.y>180:
										$zombie1.rotation_degrees.y-=360
								elif $zombie1.rotation_degrees.y-ai_look_x.rotation_degrees.y<0:
									if  $zombie1.rotation_degrees.y-ai_look_x.rotation_degrees.y>=-180:
										$zombie1.rotation_degrees.y+=rotate_speed*get_physics_process_delta_time()
									elif $zombie1.rotation_degrees.y-ai_look_x.rotation_degrees.y<-180:
										$zombie1.rotation_degrees.y+=360
				else:
					move_speed=0
					animation_tree_node["parameters/move/blend_position"]=Vector2(animation_tree_node["parameters/move/blend_position"],0).lerp(Vector2(-1,0),0.1).x
					battle_state=false

func _on_timer_timeout() -> void:
	if scene_root.user_player!=null:
		agent_node.set_target_position(scene_root.user_player.global_position)

var health=100
var player_die=false
var quit_time=0

var list_sub_lock=false

var print_A_kills_B_lock:bool=true
func zombie_die():
	if health<=0:
		$zombie1/Armature/Skeleton3D/PhysicalBoneSimulator3D.physical_bones_start_simulation()
		move_speed=0
		animation_tree_node.active=false
		if player_die==false:
			play_scream()
		player_die=true
		
		if scene_root.has_method("print_A_kills_B"):
			if murderer!=self:
				if print_A_kills_B_lock==true:
					scene_root.call_deferred("print_A_kills_B",murderer,self)
					print_A_kills_B_lock=false
	
	if player_die==true:
		quit_time+=get_physics_process_delta_time()
		if list_sub_lock==false:
			scene_root.zombies_list-=1
			list_sub_lock=true
		if quit_time>=5:
			queue_free()


var min_dis=4
func zombie_attack():
	if scene_root.user_player!=null:
		if attack_trigger.has_overlapping_bodies():
			battle_state=true
		else:
			battle_state=false

	if battle_state==true:
		var f_n=[1,2].pick_random()
		
		
		if animation_tree_node["parameters/attack1/active"]!=true:
			if animation_tree_node["parameters/attack2/active"]!=true:
				if f_n==1:
						if attack_trigger.has_overlapping_bodies():
							animation_tree_node["parameters/attack1/request"]=AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE
							return
				elif f_n==2:
					if attack_trigger.has_overlapping_bodies():
						animation_tree_node["parameters/attack2/request"]=AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE
						return
			
func hit_loss_health_event(weapon_damage):
	health-=weapon_damage
	pass
func hit_from_enemy_bullet_anim_event():
	pass

func player_3rd_hit_blood_event(bullet_pos,weapon):
	if weapon=="rifle":
		var blood_scene:Resource=preload("res://assets/particles/player_blood.tscn")
		var bs:Node=blood_scene.instantiate()
		bs.position=bullet_pos
		scene_root.add_child(bs)
		
		var blood_hit_audio:Resource=preload("res://assets/audios/rifle_blood_audio.tscn")
		var bha:Node=blood_hit_audio.instantiate()
		bha.position=bullet_pos
		scene_root.add_child(bha)
	if weapon=="pistol":
		var blood_scene:Resource=preload("res://assets/particles/player_blood.tscn")
		var bs:Node=blood_scene.instantiate()
		bs.position=bullet_pos
		scene_root.add_child(bs)
		
		var blood_hit_audio:Resource=preload("res://assets/audios/pistol_blood_audio.tscn")
		var bha:Node=blood_hit_audio.instantiate()
		bha.position=bullet_pos
		scene_root.add_child(bha)
	if weapon=="smg":
		var blood_scene:Resource=preload("res://assets/particles/player_blood.tscn")
		var bs:Node=blood_scene.instantiate()
		bs.position=bullet_pos
		scene_root.add_child(bs)
		
		var blood_hit_audio:Resource=preload("res://assets/audios/smg_blood_audio.tscn")
		var bha:Node=blood_hit_audio.instantiate()
		bha.position=bullet_pos
		scene_root.add_child(bha)
	if weapon=="sniper":
		var blood_scene:Resource=preload("res://assets/particles/player_blood.tscn")
		var bs:Node=blood_scene.instantiate()
		bs.position=bullet_pos
		scene_root.add_child(bs)
		
		var blood_hit_audio:Resource=preload("res://assets/audios/sniper_blood_audio.tscn")
		var bha:Node=blood_hit_audio.instantiate()
		bha.position=bullet_pos
		scene_root.add_child(bha)
	if weapon=="shotgun":
		var blood_scene:Resource=preload("res://assets/particles/player_blood.tscn")
		var bs:Node=blood_scene.instantiate()
		bs.position=bullet_pos
		scene_root.add_child(bs)
		
		var blood_hit_audio:Resource=preload("res://assets/audios/shotgun_blood_audio.tscn")
		var bha:Node=blood_hit_audio.instantiate()
		bha.position=bullet_pos
		scene_root.add_child(bha)
	if weapon=="machine_gun":
		var blood_scene:Resource=preload("res://assets/particles/player_blood.tscn")
		var bs:Node=blood_scene.instantiate()
		bs.position=bullet_pos
		scene_root.add_child(bs)
		
		var blood_hit_audio:Resource=preload("res://assets/audios/machine_gun_blood_audio.tscn")
		var bha:Node=blood_hit_audio.instantiate()
		bha.position=bullet_pos
		scene_root.add_child(bha)

var damage=25
@onready var attack_trigger=$zombie1/attack_range
func zombie_a_attack1_anim_event():
	if player_die==false:
			if attack_trigger.has_overlapping_bodies():
				for st in attack_trigger.get_overlapping_bodies():
					if st!=self:
						st.hit_loss_health_event(damage)
						st.murderer=self
						
						
						var sound_id=[1,2].pick_random()
						if sound_id==1:
							var attack_sound_1=preload("res://assets/audios/zombie_attack/zombie_attack_1.tscn")
							var as1=attack_sound_1.instantiate()
							as1.global_position=$zombie1/Armature/Skeleton3D/hand_R_bone_pos/hand_attack_audio.global_position
							scene_root.add_child(as1)
						elif sound_id==2:
							var attack_sound_2=preload("res://assets/audios/zombie_attack/zombie_attack_2.tscn")
							var as2=attack_sound_2.instantiate()
							as2.global_position=$zombie1/Armature/Skeleton3D/hand_R_bone_pos/hand_attack_audio.global_position
							scene_root.add_child(as2)


func _on_scream_timer_timeout() -> void:
	play_scream()

func play_scream():
	if player_die==false:
		var scream_id=[1,2,3].pick_random()
		if scream_id==1:
			var scream_1=preload("res://assets/audios/zombie_scream/scream_1.tscn")
			var s1=scream_1.instantiate()
			s1.global_position=$zombie1/Armature/Skeleton3D/mouth/scream_audio.global_position
			scene_root.add_child(s1)
		elif scream_id==2:
			var scream_2=preload("res://assets/audios/zombie_scream/scream_2.tscn")
			var s2=scream_2.instantiate()
			s2.global_position=$zombie1/Armature/Skeleton3D/mouth/scream_audio.global_position
			scene_root.add_child(s2)
		elif scream_id==3:
			var scream_3=preload("res://assets/audios/zombie_scream/scream_3.tscn")
			var s3=scream_3.instantiate()
			s3.global_position=$zombie1/Armature/Skeleton3D/mouth/scream_audio.global_position
			scene_root.add_child(s3)
