class_name Crop
extends Node2D
## Crop
##
## Purpose:
##   Root script of the reusable Crop scene. Owns the node structure only -
##   growth, watering and harvesting arrive in Phase 3.
##
## Responsibilities:
##   - Cache references to child nodes so no system searches the tree.
##
## Dependencies:
##   None yet. Balancing values (growth time, stages, sell price) will come
##   from a CropData Resource, never hardcoded here.
##
## Signals:
##   None yet. Planned: harvested - consumed by InventoryManager/EconomyManager
##   through the signal chain, never by direct calls.
##
## Extension points:
##   - Growth stages will advance on growth_timer timeout and update the
##     sprite animation (Phase 3).
##   - harvest_area lets Oddlings detect and interact with the crop.

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var harvest_area: Area2D = $HarvestArea
@onready var growth_timer: Timer = $GrowthTimer
