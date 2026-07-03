class_name PlayerInputComponent
extends Node
## PlayerInputComponent
##
## Purpose:
##   Prototype-only controller: translates keyboard input into a movement
##   direction so the first playable build can be tested by hand.
##
## Responsibilities:
##   - Read the move_* InputMap actions each physics frame.
##   - Feed the resulting direction into MovementComponent.
##
## Dependencies:
##   movement_component must be assigned in the scene.
##
## Signals:
##   None.
##
## Extension points:
##   - When Utility AI takes over (Phase 4), disable or delete this node.
##     The AI drives the same MovementComponent, so nothing else changes.

@export var movement_component: MovementComponent



func _physics_process(_delta: float) -> void:
	movement_component.direction = Input.get_vector(
		&"move_left", &"move_right", &"move_up", &"move_down"
	)
