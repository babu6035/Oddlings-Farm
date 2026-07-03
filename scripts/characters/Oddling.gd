class_name Oddling
extends CharacterBody2D
## Oddling
##
## Purpose:
##   Root script of the reusable Oddling character scene. Owns the node
##   structure and identity only - behaviour arrives in later phases.
##
## Responsibilities:
##   - Cache references to child nodes so no system searches the tree.
##   - Apply identity (name) to the visual nodes.
##
## Dependencies:
##   Child components: MovementComponent (physics movement),
##   PlayerInputComponent (prototype keyboard control), AnimationComponent
##   (directional idle/walk visuals).
##
## Signals:
##   None yet.
##
## Extension points:
##   - Task, Mood and Relationship components plus the StateMachine arrive
##     in later phases and are coordinated from here.
##   - PlayerInputComponent is removed when Utility AI takes over; the AI
##     drives the same MovementComponent.
##   - A personality Resource will replace the plain exported name.

@export_group("Identity")
@export var oddling_name: String = "Oddling"

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var navigation_agent: NavigationAgent2D = $NavigationAgent2D
@onready var interaction_area: Area2D = $InteractionArea
@onready var name_label: Label = $NameLabel
@onready var speech_bubble: Control = $SpeechBubble
@onready var movement_component: MovementComponent = $MovementComponent
@onready var player_input_component: PlayerInputComponent = $PlayerInputComponent
@onready var animation_component: AnimationComponent = $AnimationComponent


func _ready() -> void:
	name_label.text = oddling_name
	# Speech is event driven; the bubble stays hidden until dialogue exists.
	speech_bubble.hide()
