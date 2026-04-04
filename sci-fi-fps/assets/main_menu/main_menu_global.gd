extends Node

var map:String
var mode:String

var setting_bot_num:String
var setting_bot_num_i:int

var setting_difficulty:String

var setting_game_time:String
var setting_game_time_i:int

var setting_max_kills:String
var setting_max_kills_i:int

var setting_ai_grenade:String
var setting_ai_grenade_b:bool

var setting_ai_sword:String
var setting_ai_sword_b:bool

var user_name:String=""
var bot_names:Array[String]=["bot1","bot2","bot3","bot4","bot5","bot6","bot7","bot8","bot9","bot10","bot11","bot12","bot13","bot14","bot15"]


#zombies_mode
var setting_final_wave:String
var setting_final_wave_i:int

var setting_zom_difficulty:String

var setting_zombie_grenade:String
var setting_zombie_grenade_b:bool

var setting_zombie_sword:String
var setting_zombie_sword_b:bool



var pc_input_mode=false
var xbox_input_mode=false

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		pc_input_mode=true
		xbox_input_mode=false
	if event is InputEventMouseButton and event.is_pressed():
		pc_input_mode=true
		xbox_input_mode=false
	if event is InputEventJoypadButton and event.is_pressed():
		pc_input_mode=false
		xbox_input_mode=true
	if event is InputEventJoypadMotion and abs(event.axis_value)>0.5:
		pc_input_mode=false
		xbox_input_mode=true

func _physics_process(delta: float) -> void:
	
	setting_bot_num_i=int(setting_bot_num)
	setting_game_time_i=int(setting_game_time)
	setting_max_kills_i=int(setting_max_kills)
	
	setting_final_wave_i=int(setting_final_wave)
	
	if setting_ai_grenade=="open":
		setting_ai_grenade_b=true
	if setting_ai_grenade=="close":
		setting_ai_grenade_b=false
	if setting_ai_sword=="open":
		setting_ai_sword_b=true
	if setting_ai_sword=="close":
		setting_ai_sword_b=false
	
	if setting_zombie_grenade=="open":
		setting_zombie_grenade_b=true
	if setting_zombie_grenade=="close":
		setting_zombie_grenade_b=false
	if setting_zombie_sword=="open":
		setting_zombie_sword_b=true
	if setting_zombie_sword=="close":
		setting_zombie_sword_b=false
	
	
