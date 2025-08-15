class_name GatlingGun
extends CharacterBody2D

## Fire rate in shots per second.
@export_range(0, 100, 0.1, "suffix:shots/s") var fire_rate: float = 12.5
## Radian to add random inaccuracy to the projectile. See spread_direction().
@export_range(0, 180, 0.1, "radians_as_degrees") var projectile_spread: float = deg_to_rad(3)
## Position of where the projectile should spawn at.
@export var gatling_muzzle: Marker2D

## Timer for fire rate (cooldown per shot).
var cooldown_timer: float

@onready var parent: Node = get_tree().get_first_node_in_group("ProjectilesRoot")

## Takes a direction in radians and a radian of spread. 
## Returns a random direction in radians within +/- spread using randf_range().
static func spread_direction(base_direction: float, spread: float) -> float:
	return randf_range(base_direction - spread, base_direction + spread)

func _process(delta: float) -> void:
	if cooldown_timer > 0:
		cooldown_timer -= delta

func _physics_process(_delta: float) -> void:
	assert(gatling_muzzle is Marker2D)
	# Update the muzzle rotation. This is used for the direction of the projectile.
	var mouse_position = get_global_mouse_position()
	gatling_muzzle.look_at(mouse_position)
	if Input.is_action_pressed("fire") and cooldown_timer_is_stopped():
		cooldown_timer_start()
		fire()

## Fires a projectile. Caller must handle fire rate.
func fire() -> void:
	assert(parent is Node)
	assert(gatling_muzzle is Marker2D)
	## Direction of the projectile including the spread.
	var direction := spread_direction(gatling_muzzle.global_rotation, projectile_spread)
	var projectile = GatlingProjectile.create(gatling_muzzle.global_position, direction)
	parent.add_child.call_deferred(projectile)

## Starts the fire rate timer. Updated by _process().
func cooldown_timer_start() -> void:
	cooldown_timer = 1 / fire_rate

## [code]cooldown_timer <= 0[/code]
func cooldown_timer_is_stopped() -> bool:
	return cooldown_timer <= 0
