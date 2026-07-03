class_name MovementComponent
extends Node
## MovementComponent
##
## Purpose:
##   Moves the parent CharacterBody2D toward a requested direction using
##   move_and_slide(). The component only knows "which way" - it never
##   decides where to go.
##
## Responsibilities:
##   - Accelerate and decelerate toward the requested direction.
##   - Apply physics movement every physics frame.
##
## Dependencies:
##   Must be a direct child of a CharacterBody2D.
##
## Signals:
##   None yet.
##
## Extension points:
##   - Any controller can drive `direction`: PlayerInputComponent today,
##     Utility AI + NavigationAgent2D in Phase 4. Swapping controllers
##     never touches this component.
##   - Personality speed modifiers will scale `speed` from a Resource.

@export_group("Movement")
@export var speed: float = 60.0
@export var acceleration: float = 400.0
@export var friction: float = 500.0

## Requested movement direction. Written by a controller; length is clamped
## to 1 on use, so analog and AI inputs can be fed in directly.
var direction: Vector2 = Vector2.ZERO

var _body: CharacterBody2D


func _ready() -> void:
	_body = get_parent() as CharacterBody2D
	assert(_body != null, "MovementComponent must be a direct child of a CharacterBody2D.")


func is_moving() -> bool:
	return _body.velocity.length_squared() > 0.01


func _physics_process(delta: float) -> void:
	var target_velocity: Vector2 = direction.limit_length(1.0) * speed
	if target_velocity == Vector2.ZERO:
		_body.velocity = _body.velocity.move_toward(Vector2.ZERO, friction * delta)
	else:
		_body.velocity = _body.velocity.move_toward(target_velocity, acceleration * delta)
	_body.move_and_slide()
