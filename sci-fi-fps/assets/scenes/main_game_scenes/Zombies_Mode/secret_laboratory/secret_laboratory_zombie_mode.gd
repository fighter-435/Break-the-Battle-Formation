extends Node3D
@onready var user_player_point=$player/human1
var user_player:Node=null

var died_zombies:int=0
var players_name:Array[String]=[]

var mode:String="zombie"

var player_ready:bool=false

var game_start:bool=false
var game_over:bool=false



@onready var current_map_scene:String="res://assets/scenes/main_game_scenes/Zombies_Mode/secret_laboratory/secret_laboratory_zombie_mode.tscn"
@onready var secret_laboratory_environment:Resource=preload("res://assets/scenes/secret_laboratory/secret_laboratory.tres")

func _ready() -> void:
	if UserData.voxelgi_data==false:
		$VoxelGI.visible=false
	if UserData.voxelgi_data==true:
		$VoxelGI.visible=true
	get_tree().root.mesh_lod_threshold=UserData.lod_data
	get_tree().root.scaling_3d_scale=UserData.render_resolution_data
	get_tree().root.use_occlusion_culling=true
	
	use_zombie_position.append($player/zombie1)
	use_zombie_position.append($player/zombie3)
	use_zombie_position.append($player/zombie5)

func _physics_process(delta: float) -> void:
	if game_start==true:
		wave_update()
		print(zombies_list," ",zombies_instance_num," ",wait_time)
	if game_over==true:
		game_result()


@onready var main_menu_scene:String="res://assets/main_menu/main_menu.tscn"
var end_timer:float=0
func game_result():
	
	end_timer+=get_physics_process_delta_time()
	if end_timer>=7:
		UserData.user_data_save()
		var progress:Array[float]=[]
		ResourceLoader.load_threaded_request(main_menu_scene)
		ResourceLoader.load_threaded_get_status(main_menu_scene,progress)
		if progress[0]==1:
			
			var packed_scene:Resource=ResourceLoader.load_threaded_get(main_menu_scene)
			get_tree().change_scene_to_packed(packed_scene)
			

var first_wave=true
var wait_time=0.01
var break_time=10
var wave_n=1
var wave_max=7
var wave_add_health=1
func wave_update():
	if first_wave==true:
		wait_time+=get_physics_process_delta_time()
		if wait_time>=1:
			wait_time=0.01
		if wait_time==0.01:
			if instance_over==false:
				zombies_instance()
				first_wave=false
	else:
		if instance_over==true&&zombies_list==0:
			wait_time+=get_physics_process_delta_time()
			if wait_time>=break_time:
				wait_time=0
			if wait_time==0:
				wave_n+=1

				if wave_n<wave_max:
					zombies_instance_num+=3*wave_n
					instance_over=false
				else:
					wave_add_health+=1
					zombies_instance_num=3*wave_max
					instance_over=false
		else:
			if instance_over==false:
				zombies_instance()
	

var zombies_instance_num=3#生成总数
var use_zombie_position_id=0#0,1,2
var use_zombie_position=[]#生成位置节点
var instance_over=false
var zombies_list=0
var zombies_max=30
func zombies_instance():
	if zombies_instance_num>0:
		if use_zombie_position_id<3:
			# instance
			var zombie_id=[0,1].pick_random()
			if zombie_id==0:
				if use_zombie_position[use_zombie_position_id].has_overlapping_areas()==false:
					var zombie1=preload("res://assets/zombies/zombie1/zombie_1.tscn")
					var z1=zombie1.instantiate()
					use_zombie_position[use_zombie_position_id].add_child(z1)
					z1.health*=wave_add_health
					zombies_list+=1
					zombies_instance_num-=1
					use_zombie_position_id+=1
			elif zombie_id==1:
				if use_zombie_position[use_zombie_position_id].has_overlapping_areas()==false:
					var zombie2=preload("res://assets/zombies/zombie2/zombie_2.tscn")
					var z2=zombie2.instantiate()
					use_zombie_position[use_zombie_position_id].add_child(z2)
					z2.health*=wave_add_health
					zombies_list+=1
					zombies_instance_num-=1
					use_zombie_position_id+=1
			# instance
		else:
			use_zombie_position_id=0
	else:
		instance_over=true

func print_A_kills_B(A:Node,B:Node):
	if A!=null&&B!=null:
		if A.user_name==UserData.user_name_data:
			UserData.kills_data_n+=1
