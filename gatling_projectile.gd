class_name GatlingProjectile
extends CharacterBody2D

## The starting position of the projectile.
@export var base_position: Vector2
## The starting direction of the projectile.
@export_range(0, 360, 0.1, "radians_as_degrees") var base_direction: float
## The speed of the projectile in pixels per second.
@export_range(0, 2000, 1, "suffix:px/s") var projectile_speed: float = 1000
## Apply gravity to the projectile in pixels per second squared.
@export_range(0, 10, 0.1, "suffix:px/s^2") var projectile_gravity: float
## How long the projectile should live before queue_free().
@export_range(0, 30, 0.1, "suffix:s") var base_lifetime: float = 3

## Timer for base_lifetime.
var lifetime_timer: float

## Instantiates a [GatlingProjectile] [PackedScene]. 
## Provide the global position and direction of the projectile.
static func create(_global_position: Vector2, direction: float) -> GatlingProjectile:
	var gatling_projectile := preload("res://gatling_projectile.tscn")
	var instance: = gatling_projectile.instantiate()
	instance.global_position = _global_position
	instance.base_direction = direction
	return instance

func _enter_tree() -> void:
	lifetime_timer = base_lifetime
	# Convert angle to Vector2 direction and set initial velocity.
	var direction := Vector2.from_angle(base_direction)
	velocity = direction * projectile_speed

func _process(delta: float) -> void:
	# Destroy when lifetime expires.
	lifetime_timer -= delta
	if lifetime_timer <= 0:
		queue_free()

func _physics_process(delta: float) -> void:
	# Apply gravity.
	velocity.y += projectile_gravity
	# Rotate the node to match velocity angle.
	rotation = velocity.angle()
	move_and_collide(velocity * delta)
