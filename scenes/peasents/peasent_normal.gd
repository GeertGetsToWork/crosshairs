extends CharacterBody2D

const MOVEMENTSPEED : int = 20

const RANGEDISTANCEPLUS : int = 100
const RANGEDISTANCEMINUS : int = -100

const WARMTHMAX : int = 1000
const WARMTHGAIN : int = 15
const WARMTHLOSS : int = 1
const WARMTHNEEDEDLIMIT : int = 150

#state list
const ROAMING : int = 1
const SEEKWARMTH : int = 2

var currentState = ROAMING

var destination : Vector2 = Vector2.ZERO

var currentWarmth : float = WARMTHMAX

var breathScene := preload("res://scenes/peasents/breath.tscn")

func _ready() -> void:
	destination = position + Vector2(randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS), randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS))
	$movementLine.points = [0, destination-position]
	$Timer_walk.start()
	$Timer_breath.start()
	pass

func action_state(delta):
	match(currentState):
		ROAMING:
			if($Timer_walk.paused != false):
				$Timer_walk.paused = false
		SEEKWARMTH:
			if($Timer_walk.paused != true):
				$Timer_walk.paused = true
			destination = get_closest_heating_source()
	var movementDirection = destination - position
	$movementLine.points = [0, destination-position]
	velocity= movementDirection.normalized() * MOVEMENTSPEED
	move_and_slide()
	pass
	

func get_closest_heating_source():
	var heatList  = get_tree().get_nodes_in_group("heatingSource")
	var newDestination = heatList[0].position
	for i in len(heatList):
		var tempDirection = heatList[i].position - position
		if (tempDirection.length() < (newDestination - position).length()):
			newDestination = heatList[i].position
	return newDestination

func warmth_handling(delta):
	var checkHeating = $hitbox.get_overlapping_areas()
	var inHeating = false
	for i in len(checkHeating):
		if checkHeating[i].is_in_group("heatedArea"):
			if(checkHeating[i].currentlyHeating == true):
				inHeating = true
	
	if(inHeating == true):
		if(currentWarmth + WARMTHGAIN >= WARMTHMAX):
			currentWarmth += (WARMTHMAX - currentWarmth) * delta
		else:
			currentWarmth += WARMTHMAX * delta
	else:
		currentWarmth -= WARMTHLOSS

func check_state():
	if(currentWarmth <= WARMTHNEEDEDLIMIT):
		currentState = SEEKWARMTH
	else:
		currentState = ROAMING
	pass

func _process(delta: float) -> void:
	action_state(delta)
	
	warmth_handling(delta)
	
	check_state()

func _on_timer_walk_timeout() -> void:
	destination = position + Vector2(randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS), randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS))
	$movementLine.points = [0, destination-position]
	$Timer_walk.start()
	pass # Replace with function body.


func _on_timer_breath_timeout() -> void:
	var tempScene = breathScene.instantiate()
	if(destination.x < position.x):
		tempScene.direction = 0 
	tempScene.position = position
	get_parent().add_child(tempScene)
	pass # Replace with function body.

func getting_killed():
	queue_free()
