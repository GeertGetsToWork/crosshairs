extends CharacterBody2D

	#defines
const BASEMOVEMENTSPEED : int = 20
const HUNTINGMOVEMENTSPEED : int = 30

const RANGEDISTANCEPLUS :int = 100
const RANGEDISTANCEMINUS : int = -100

const HUNGERMAX : int = 100
const HUNGERLOSS : int =  5
const HUNGERLIMIT : int = 25

const ROAMING : int = 1
const HUNTING : int =  2

#variables
var currentState : int = ROAMING
var currentHunger : int = HUNGERMAX
var destination : Vector2 = Vector2.ZERO
var targetPeasent : CharacterBody2D = null
var targetFound : bool = false


#godot functions
func _ready() -> void:
	destination = position + Vector2(randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS), randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS))
	$movementLine.points = [0, destination-position]
	$Timer_walk.start()
	$Timer_hunger.start()
	pass

func _process(delta: float) -> void:
	var movementDirection = destination - position
	$movementLine.points = [0, destination-position]
	match(currentState):
		ROAMING:
			velocity = movementDirection.normalized() * BASEMOVEMENTSPEED
		HUNTING:
			velocity = movementDirection.normalized() * HUNTINGMOVEMENTSPEED
	
	move_and_slide()
	state_machine()
	check_state()
	pass

#signal functions
func _on_timer_walk_timeout() -> void:
	destination = position + Vector2(randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS), randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS))
	$movementLine.points = [0, destination-position]
	$Timer_walk.start()

func _on_timer_hunger_timeout() -> void:
	currentHunger -= HUNGERLOSS
	$Timer_hunger.start()

func _on_hitbox_area_entered(area: Area2D) -> void:
	if(!is_instance_valid(targetPeasent)):
		return
	if(area == targetPeasent.get_node("hitbox")):
		area.getting_killed()
		currentHunger = HUNGERMAX
	pass # Replace with function body.

#curstom functions
func state_machine():
	match(currentState):
		ROAMING:
			if($Timer_walk.paused != false):
				$Timer_walk.paused = false
		HUNTING:
			if($Timer_walk.paused != true):
				$Timer_walk.paused = true
			if(targetFound == false):
				destination = get_closest_peasent()
				targetFound = true
			else:
				destination = hunt_peasent_target()

func check_state():
	if(currentHunger <= HUNGERLIMIT):
		currentState = HUNTING
	else:
		currentState = ROAMING

func get_closest_peasent():
	var peasentList  = get_tree().get_nodes_in_group("peasent")
	var newDestination = Vector2(99999,99999)
	for i in len(peasentList):
		if(peasentList[i].get_class() != "CharacterBody2D"): #if not the scene root
			break
		var tempDirection = peasentList[i].position - position
		if (tempDirection.length() < (newDestination - position).length()):
			targetPeasent = peasentList[i]
			newDestination = peasentList[i].position
	return newDestination

func hunt_peasent_target():
	#print(is_instance_valid(targetPeasent))
	if(!is_instance_valid(targetPeasent)):
		return get_closest_peasent()
	return targetPeasent.position
	#var getPeasent = get_parent().get_child()
	pass

func getting_killed():
	queue_free()
