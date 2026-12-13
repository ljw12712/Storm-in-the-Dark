extends CharacterBody2D
const SPEED = 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = 982
	position.y = 636
	$ColorRect2.visible = true
	$"../CanvasLayer".visible = false
	$"../CanvasLayer2".visible = false
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * SPEED
	move_and_slide()
	


func _on_timer_timeout() -> void:
	$ColorRect2.visible = false
	$Timer2.wait_time = randf_range(0.5, 1)
	$Timer2.start()

func _on_timer_2_timeout() -> void:
	$ColorRect2.visible = true
	$Timer.wait_time = randf_range(1.5, 6)
	$Timer.start()
	
	
func die() -> void:
	position.x = 982
	position.y = 636
	get_tree().change_scene_to_file("res://Scenes/dead.tscn")



func flashlight() -> void:
	$"../CanvasLayer".visible = true
	$"../CanvasLayer2".visible = true
	
