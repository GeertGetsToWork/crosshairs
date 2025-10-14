extends Area2D

#defines
const MOVEMENTSPEED := 20

const RANGEDISTANCEPLUS := 100
const RANGEDISTANCEMINUS := -100

const HUNGERMAX : int = 100
const HUNGERLOSS : int =  1
const HUNGERLIMIT : int = 25

const ROAMING : int = 1
const HUNTING : int =  2
#variables
var currentState = ROAMING

var destination := Vector2.ZERO
var currentHunger : int = HUNGERMAX

func _ready() -> void:
	destination = position + Vector2(randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS), randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS))
	$movementLine.points = [0, destination-position]
	$Timer_walk.start()
	$Timer_hunger.start()
	pass

func _process(delta: float) -> void:
	print("here")
	var movementDirection = destination - position
	$movementLine.points = [0, destination-position]
	position += delta * movementDirection.normalized() * MOVEMENTSPEED
	
	state_machine()
	
	check_state()

#timer functions
func _on_timer_walk_timeout() -> void:
	destination = position + Vector2(randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS), randi_range(RANGEDISTANCEMINUS, RANGEDISTANCEPLUS))
	$movementLine.points = [0, destination-position]
	$Timer_walk.start()
	pass # Replace with function body.

func _on_timer_hunger_timeout() -> void:
	currentHunger -= HUNGERLOSS
	print(currentHunger)
	$Timer_hunger.start()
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
			destination = get_closest_peasent()

func check_state():
	print("\n\n\n yoy\n\n\n")
	if(currentHunger <= HUNGERLIMIT):
		currentState = HUNTING
	else:
		currentState = ROAMING
	pass

func get_closest_peasent():
	var peasentList  = get_tree().get_nodes_in_group("peasent")
	var newDestination = peasentList[0].position
	for i in len(peasentList):
		var tempDirection = peasentList[i].position - position
		if (tempDirection.length() < (newDestination - position).length()):
			newDestination = peasentList[i].position
	return newDestination

func getting_killed():
	print("hit")
	queue_free()
