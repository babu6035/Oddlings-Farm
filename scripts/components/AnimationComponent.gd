class_name AnimationComponent
extends Node
## AnimationComponent
##
## Purpose:
##   Chooses the correct idle/walk animation from the movement state and
##   facing direction. Visual only - it never decides behaviour.
##
## Responsibilities:
##   - Track the last facing direction so idle keeps facing the same way.
##   - Play the directional idle/walk animation, flipping horizontally
##     for leftward facing (side art is authored facing right).
##
## Dependencies:
##   animated_sprite and movement_component must be assigned in the scene.
##
## Signals:
##   None.
##
## Extension points:
##   - Work/carry/sleep/celebrate animations join the mapping when the
##     state machine arrives; the facing logic stays unchanged.

const ANIM_IDLE_DOWN: StringName = &"idle"
const ANIM_IDLE_SIDE: StringName = &"idle_right"
const ANIM_IDLE_UP: StringName = &"idle_up"
const ANIM_WALK_DOWN: StringName = &"walk_down"
const ANIM_WALK_SIDE: StringName = &"walk_right"
const ANIM_WALK_UP: StringName = &"walk_up"

@export var animated_sprite: AnimatedSprite2D
@export var movement_component: MovementComponent

var _facing: Vector2 = Vector2.DOWN


func _physics_process(_delta: float) -> void:
	if movement_component.direction != Vector2.ZERO:
		_facing = movement_component.direction
	_apply_animation(movement_component.is_moving())


func _apply_animation(moving: bool) -> void:
	var flip: bool = false
	var animation: StringName

	# Dominant axis picks the row; side art faces right, so left is a flip.
	if absf(_facing.x) >= absf(_facing.y):
		animation = ANIM_WALK_SIDE if moving else ANIM_IDLE_SIDE
		flip = _facing.x < 0.0
	elif _facing.y < 0.0:
		animation = ANIM_WALK_UP if moving else ANIM_IDLE_UP
	else:
		animation = ANIM_WALK_DOWN if moving else ANIM_IDLE_DOWN

	animated_sprite.flip_h = flip
	if animated_sprite.animation != animation or not animated_sprite.is_playing():
		animated_sprite.play(animation)
