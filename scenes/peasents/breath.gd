extends Sprite2D

const RIGHTLOOKING = 0
const LEFTLOOKING = 1

var direction := 0

func _ready() -> void:
	match(direction):
		RIGHTLOOKING:
			pass
		LEFTLOOKING:
			flip_h = true
	$destroy_timer.start()
	#print("breath created")


func _on_destroy_timer_timeout() -> void:
	queue_free()
