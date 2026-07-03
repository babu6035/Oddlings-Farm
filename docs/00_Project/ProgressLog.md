# Oddlings Farm - Progress Log

Version: 1.0

Purpose

Tracks daily development progress.

Every work session should update this file.

---

# Current Version

v0.1.0

---

# Current Milestone

Phase 1 - Core Framework

Status

🟨 In Progress

---

# Completed

## Documentation

✅ Project.md

✅ GDD.md

✅ Architecture.md

✅ CodingStandards.md

✅ ClaudeRules.md

✅ SceneHierarchy.md

✅ GameplayRules.md

✅ AIBehavior.md

✅ ArtStyle.md

✅ AssetPipeline.md

✅ SaveSystem.md

✅ DataModel.md

✅ Roadmap.md

## Phase 1 - Core Framework

✅ GameManager autoload (game state, pause, day/time)

✅ FarmWorld scene structure

✅ FarmWorld configured (camera, tilemaps, navigation) and set as main scene

✅ Oddling scene (reusable CharacterBody2D with structure only)

✅ Crop scene (reusable Node2D with structure only)

✅ Player-controlled movement prototype (MovementComponent + PlayerInputComponent)

✅ Directional idle/walk animations with horizontal flip (AnimationComponent)

✅ Camera follow with smoothing and pixel snap (CameraController)

✅ InputMap actions (move_left / move_right / move_up / move_down, WASD + arrows)

---

# Current Task

Playtest the first playable prototype: walk the Oddling around the farm.

---

# Next Task

Continue Phase 1 - Core Framework

- EventBus autoload
- Remaining managers
- Camera controller
- Input

---

# Known Issues

None

---

# Ideas

- Add butterflies
- More idle animations
- Seasonal festivals
- Pet Oddlings

---

# Development Sessions

## Session 001

Date

YYYY-MM-DD

Completed

- Created documentation
- Planned architecture

Time

2 hours

Notes

Project foundation completed.

---

## Session 002

Date

YYYY-MM-DD

Completed

- Created project folders
- Setup Git
- Configured Godot

Time

3 hours

Notes

Ready for coding.

---

## Session 003

Date

2026-07-03

Completed

- Created GameManager autoload (game state, pause, current day, in-game clock)
- Registered GameManager in project.godot
- Created FarmWorld scene structure (Camera2D, TerrainTileMap, CropTileMap, NavigationRegion2D, Buildings, Oddlings, Effects, UI)
- Attached FarmWorld.gd with cached container references

Time

-

Notes

Phase 1 started. FarmWorld intentionally omits WorldEnvironment, WaterTileMap, Objects and Debug nodes until approved. No gameplay logic yet.

---

## Session 004

Date

2026-07-03

Completed

- Restored the Oddlings container node in FarmWorld and moved the Oddling instance into it (parent for all spawned Oddlings; managers iterate it instead of searching the tree)
- Created reusable Crop scene (Node2D, AnimatedSprite2D, HarvestArea + CollisionShape2D, GrowthTimer) with editor_description on every node
- Created Crop.gd (class_name Crop, cached @onready references, no gameplay logic)

Time

-

Notes

Structure only - growth, watering, harvesting and economy intentionally not implemented. Crop balancing will come from a CropData Resource in Phase 3.

---

## Session 005

Date

2026-07-03

Completed

- First playable prototype: player-controlled Oddling movement
- MovementComponent (move_and_slide, exported speed/acceleration/friction, controller-agnostic direction)
- PlayerInputComponent (prototype keyboard control; will be replaced by Utility AI feeding the same MovementComponent)
- AnimationComponent (directional idle/walk from the 6 SpriteFrames animations, horizontal flip for left)
- CameraController (follows the Oddling, physics-synced, smoothing; set_limits() prepared for land expansion)
- InputMap actions move_left/right/up/down (WASD + arrow keys)
- Pixel snap enabled (2d/snap/snap_2d_transforms_to_pixel)

Time

-

Notes

No AI, tasks, crop interaction, harmony, economy or save logic. NavigationAgent2D remains configured but unused until Phase 4.

---

# Statistics

Development Sessions

5

Features Completed

21

Systems Completed

2

Known Bugs

0

---

# Reminder

Before starting a new session

Read:

Project.md

Architecture.md

Roadmap.md

ProgressLog.md