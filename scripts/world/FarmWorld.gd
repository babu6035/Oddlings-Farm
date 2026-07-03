extends Node2D
## FarmWorld
##
## Purpose:
##   Root of the main gameplay scene. Holds the world structure:
##   tilemaps, navigation, and container nodes for dynamic content.
##
## Responsibilities:
##   - Own the scene-tree containers that other systems spawn into.
##   - Expose cached references so systems never search the tree.
##
## Dependencies:
##   None yet. Gameplay systems will connect through signals/managers.
##
## Signals:
##   None yet.
##
## Extension points:
##   - Spawning (Oddlings, buildings, effects) will parent into the
##     container nodes below.
##   - World interaction handling will be added in later phases.

@onready var terrain_tile_map: TileMapLayer = $TerrainTileMap
@onready var crop_tile_map: TileMapLayer = $CropTileMap
@onready var navigation_region: NavigationRegion2D = $NavigationRegion2D
@onready var buildings: Node2D = $Buildings
@onready var oddlings: Node2D = $Oddlings
@onready var effects: Node2D = $Effects
@onready var ui: CanvasLayer = $UI
