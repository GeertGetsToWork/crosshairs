extends Area2D

const MOUSEOFFSET = 10

var targetArea : Area2D = null

var currentPosition : Vector2

var zoomed : bool = false

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	currentPosition = position

#func _process(delta: float) -> void:
	#zoom_control()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		cross_movement()
	if event is InputEventMouseButton and get_tree().paused == false:
		if(Input.is_action_just_pressed("Left_click") and targetArea != null):
			targetArea.getting_killed()
		else:
			zoom_control()
	if(get_tree().paused == true):
		$Camera2D.enabled = false
		zoomed = false

#signaled
func _on_area_entered(area: Area2D) -> void:
	if(area.is_in_group("npc")):
		targetArea = area
		area.get_node("Sprite2D").get_material().set_shader_parameter("onoff", true)
	pass # Replace with function body.

func _on_area_exited(area: Area2D) -> void:
	if(area.is_in_group("npc")):
		targetArea = null
		area.get_node("Sprite2D").get_material().set_shader_parameter("onoff", false)
	pass # Replace with function body.


#custom
func cross_movement():
	var curser = get_viewport().get_mouse_position()
	position = curser + Vector2(MOUSEOFFSET,MOUSEOFFSET)
	

func zoom_control():
	if(Input.is_action_pressed("Right_click") and not zoomed):
		$Camera2D.enabled = true
		zoomed = true
	
	if(!Input.is_action_pressed("Right_click") and zoomed):
		$Camera2D.enabled = false
		zoomed = false
