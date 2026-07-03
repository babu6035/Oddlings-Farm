class_name CameraController
extends Camera2D
## CameraController
##
## Purpose:
##   Follows a target node smoothly. Pixel snapping is handled by the
##   project's 2D transform snap setting plus built-in position smoothing.
##
## Responsibilities:
##   - Track the target every physics frame (targets move in physics).
##   - Expose set_limits() so land expansion can widen the view later.
##
## Dependencies:
##   target must be assigned in the scene.
##
## Signals:
##   None.
##
## Extension points:
##   - Zoom controls and screen shake (SceneHierarchy.md).
##   - Limit recalculation when land is unlocked - limits are static for
##     now and are NOT computed at runtime yet.

@export var target: Node2D


func _ready() -> void:
	if target == null:
		return
	# Start on the target instead of gliding across the farm on load.
	global_position = target.global_position
	reset_smoothing()


func _physics_process(_delta: float) -> void:
	if target == null:
		return
	global_position = target.global_position


## Clamp the view to a world-space rectangle (e.g. newly unlocked land).
func set_limits(rect: Rect2i) -> void:
	limit_left = rect.position.x
	limit_top = rect.position.y
	limit_right = rect.end.x
	limit_bottom = rect.end.y
