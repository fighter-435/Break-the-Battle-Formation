extends Camera3D
var movespeed:float=5
var mouse_speed:float=0.1
func _input(event: InputEvent) -> void:
	Input.set_mouse_mode(2)
	if event is InputEventMouseMotion:
		self.rotation_degrees.y-=event.relative.x*mouse_speed
		self.rotation_degrees.x-=event.relative.y*mouse_speed

func _physics_process(delta: float) -> void:
	
	if Input.is_key_pressed(KEY_W):
		translate(Vector3(0,0,-movespeed*delta))
	if Input.is_key_pressed(KEY_S):
		translate(Vector3(0,0,movespeed*delta))
	if Input.is_key_pressed(KEY_A):
		translate(Vector3(-movespeed*delta,0,0))
	if Input.is_key_pressed(KEY_D):
		translate(Vector3(movespeed*delta,0,0))
	if Input.is_key_pressed(KEY_E):
		translate(Vector3(0,movespeed*delta,0))
	if Input.is_key_pressed(KEY_Q):
		translate(Vector3(0,-movespeed*delta,0))
	if Input.is_action_just_pressed("quit_game"):
		get_tree().quit()
	if Input.is_key_pressed(KEY_SHIFT):
		movespeed=10
	else:
		movespeed=5
