extends Node2D
var battery = 100
var following = false
const MAX_DISTANCE = 2500
var gbrightness = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D2.rotation = -1



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var mouse_distance = get_global_mouse_position().distance_squared_to($Sprite2D2/Marker2D.global_position)
	if mouse_distance < MAX_DISTANCE and Input.is_action_just_pressed("click"):
		following = true
	if Input.is_action_just_released("click"):
		following = false
	
	
		
	if following:
		var angle = get_global_mouse_position().angle_to_point($Sprite2D2/Marker2D.global_position) + -(PI/2)
		var difference = $Sprite2D2/Marker2D2.position.rotated($Sprite2D2.rotation)
		var angle_rotation = $default.position.angle_to(difference)
		var final_angle = remap(angle_rotation, -3.14, 3.14, 0, 100)
		var really_final_angle = lerp_angle($Sprite2D2.rotation, angle, 0.3)
		var angle_value = remap(really_final_angle, -1, 2.3, 1, 11)
		angle_value = clamp(angle_value, 1, 11)
		var brightness = remap(angle_value, 1, 11, 0, 0.8)
		brightness = 1 - brightness
		gbrightness = brightness
		
		
		$"../../Player/ColorRect2".color = Color(remap(5, 0, 255, 0, 1), remap(7, 0, 255, 0, 1), remap(39, 0, 255, 0, 1), brightness)
		$Sprite2D2.rotation = clampf(really_final_angle, -1, 2.3)
	battery = battery - ((1 - gbrightness) * delta * 70)
	battery = clamp(battery, 0, 100)
	if battery <= 0:
		$"../../Player/ColorRect2".color = Color(remap(5, 0, 255, 0, 1), remap(7, 0, 255, 0, 1), remap(39, 0, 255, 0, 1), 1)
		$"..".queue_free()
	var battery_string = "Battery: %s%% left" % [int(battery)]
	
	$"../../CanvasLayer2/Label3".text = battery_string
	
