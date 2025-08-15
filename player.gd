class_name Player
extends CharacterBody2D

## Player speed in pixels per second.
@export_range(0, 1000, 1, "suffix:px/s") var player_speed = 350.0

## Bool to keep track when the player node is flipped horizontally via scale.x = -1.
## It is facing to the right by default.
var facing_right := true

func _physics_process(delta: float) -> void:
	update_facing_direction()
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * player_speed
	move_and_collide(velocity * delta)

## Flips the player node horizontally based on mouse position via scale.x = -1.
func update_facing_direction():
	var is_mouse_right = get_global_mouse_position().x > global_position.x
	# Apply scale only when changing direction. Otherwise will flip every frame.
	if is_mouse_right != facing_right:
		scale.x = -1
		facing_right = !facing_right
