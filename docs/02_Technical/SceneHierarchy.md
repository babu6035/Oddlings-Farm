# Oddlings Farm - Scene Hierarchy

Version: 1.0

Engine: Godot 4.7 Stable

---

# Purpose

This document defines every major scene in the project.

It specifies:

- Scene responsibilities
- Node hierarchy
- Attached scripts
- Child nodes
- Reusability
- Dependencies

All scenes should follow this structure unless a design decision requires otherwise.

---

# Project Scene Structure

res://scenes/

├── world/
├── characters/
├── crops/
├── buildings/
├── ui/
├── environment/
├── effects/
├── objects/
└── debug/

---

# FarmWorld

Main gameplay scene.

Responsibilities

- Load the farm
- Spawn Oddlings
- Hold TileMaps
- Handle world interactions
- Connect managers

Scene Tree

FarmWorld (Node2D)

├── Camera2D
├── WorldEnvironment
├── TerrainTileMap
├── CropTileMap
├── WaterTileMap
├── NavigationRegion2D
├── Buildings
├── Objects
├── Oddlings
├── Effects
├── UI
└── Debug

Script

FarmWorld.gd

---

# Camera

Camera2D

Responsibilities

- Follow player
- Zoom
- Screen shake
- Camera limits

Script

CameraController.gd

---

# TerrainTileMap

TileMapLayer

Responsibilities

- Ground
- Paths
- Grass
- Decoration tiles

No gameplay logic.

---

# CropTileMap

TileMapLayer

Responsibilities

- Crop placement
- Growth visualization
- Harvest visuals

Gameplay handled by CropManager.

---

# NavigationRegion2D

NavigationRegion2D

Responsibilities

- Oddling pathfinding

Navigation updates when:

- Land unlocked
- Buildings placed

---

# Buildings

Node2D

Contains

Barn

Market

Rest Huts

Future Buildings

---

# Objects

Node2D

Contains

Dropped Items

Decorations

Interactive Objects

---

# Oddlings

Node2D

Responsibilities

Parent node for all active Oddlings.

Oddlings are spawned dynamically.

---

# Effects

Node2D

Responsibilities

Particles

Weather

Sparkles

Harvest Effects

Footprints

Floating Text

---

# UI

CanvasLayer

Contains

HUD

Harmony Meter

Inventory

Task Board

Pause Menu

Notifications

Dialogue

---

# Debug

Node2D

Only enabled during development.

Contains

Navigation Debug

Task Debug

AI Debug

FPS

Collision Debug

---

# Oddling Scene

Oddling (CharacterBody2D)

├── Sprite
├── Shadow
├── AnimationPlayer
├── NavigationAgent2D
├── InteractionArea
├── SpeechBubble
├── StateMachine
├── MoodIcon
└── NameLabel

Script

Oddling.gd

Responsibilities

Movement

Task execution

Animation coordination

AI component management

---

# Crop Scene

Crop (Node2D)

├── Sprite
├── AnimationPlayer
├── GrowthTimer
├── HarvestArea
└── Particles

Script

Crop.gd

Responsibilities

Growth

Water state

Harvest

Stage updates

---

# Barn

Barn (Node2D)

├── Sprite
├── InteractionArea
└── StorageUI

Script

Barn.gd

Responsibilities

Store harvested crops

Open inventory

---

# Market

Market (Node2D)

├── Sprite
├── ShopKeeper
├── InteractionArea
└── SellUI

Script

Market.gd

Responsibilities

Sell crops

Price updates

Coin rewards

---

# Rest Hut

RestHut (Node2D)

├── Sprite
├── InteractionArea
└── SleepMarker

Script

RestHut.gd

Responsibilities

Recover Oddling mood

Reduce fatigue

Increase Harmony

---

# HUD

CanvasLayer

├── HarmonyMeter
├── CoinCounter
├── DayDisplay
├── TimeDisplay
├── NotificationPanel
└── PauseButton

Script

HUD.gd

---

# Inventory UI

Control

├── ItemGrid
├── ItemInfo
├── CoinLabel
└── CloseButton

Script

InventoryUI.gd

---

# Assignment Board

Control

├── Oddling List
├── Role List
├── Farm Zones
└── Assign Button

Script

TaskBoard.gd

Responsibilities

Assign jobs

Assign work zones

Display Oddling status

---

# Dialogue Bubble

SpeechBubble

Control

├── Panel
└── Label

Script

SpeechBubble.gd

Reusable by

Oddlings

NPCs

Future visitors

---

# Floating Text

FloatingText

Node2D

├── Label
└── AnimationPlayer

Used for

+Coins

Relationship changes

Harmony changes

Harvest

Experience

---

# Weather System

Weather

Node2D

Children

Rain

Snow

Leaves

Clouds

Lightning (future)

Script

WeatherManager.gd

---

# Audio

AudioManager (Autoload)

Controls

Music

Ambient sounds

Footsteps

UI sounds

Creature voices

---

# Scene Rules

Each scene should have one clear responsibility.

Avoid deeply nested scene trees.

Maximum recommended depth:

5 levels.

If a scene becomes too large:

Split it into reusable child scenes.

---

# Reusable Scenes

Always build these as reusable prefabs.

Oddling

Crop

Floating Text

Speech Bubble

Particle Effects

Buttons

Inventory Slot

Notification

Market Stall

Tree

Rock

Fence

Decoration

---

# Scene Communication

Scenes should communicate through:

Signals

↓

Managers

↓

EventBus

Avoid direct scene references whenever possible.

---

# Future Scenes

Season Manager

Festival Area

Fishing Pond

Cave

Forest

Mountain

NPC Village

Player House

Animal Pens

Greenhouse

Magic Shrine

---

# Final Principle

A scene should answer one question:

"What is this object responsible for?"

If the answer contains multiple unrelated responsibilities,
split the scene into smaller reusable scenes.