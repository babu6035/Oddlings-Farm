# Oddlings Farm - Architecture

Version: 1.0

Engine: Godot 4.7 Stable

Language: GDScript

Architecture Pattern:
Data-Driven + Component-Based + Event-Driven

---

# Philosophy

Every gameplay system should be:

- Independent
- Reusable
- Easy to test
- Easy to extend
- Communicate through Signals
- Avoid hard references whenever possible

Game data belongs inside Resources.

Game logic belongs inside Components.

Managers coordinate systems.

UI only displays data.

---

# High Level Architecture

Game

│

├── World

├── Characters

├── Crops

├── Buildings

├── Inventory

├── Economy

├── Harmony

├── Relationships

├── UI

├── Audio

└── Save System

---

# Folder Structure

res://

addons/

assets/

audio/

fonts/

music/

sfx/

sprites/

tilesets/

docs/

resources/

characters/

crops/

items/

personality/

scenes/

world/

characters/

crops/

buildings/

ui/

scripts/

autoload/

managers/

components/

systems/

ui/

utilities/

tests/

---

# Autoload Managers

GameManager

Responsibilities

- Game state
- Pause
- Day progression
- Global references

----------------------------------

TaskManager

Responsibilities

- Create tasks
- Assign tasks
- Complete tasks
- Queue priorities

----------------------------------

HarmonyManager

Responsibilities

- Global harmony
- Harmony modifiers
- Events
- Bonuses

----------------------------------

RelationshipManager

Responsibilities

- Friendships
- Rivalries
- Jealousy
- Mood influence

----------------------------------

EconomyManager

Responsibilities

- Coins
- Prices
- Selling
- Daily market updates

----------------------------------

InventoryManager

Responsibilities

- Storage
- Crop inventory
- Item stacks

----------------------------------

SaveManager

Responsibilities

- Save
- Load
- Serialization

----------------------------------

AudioManager

Responsibilities

- Music
- Ambient sounds
- Sound effects

----------------------------------

EventBus

Responsibilities

Global Signals only.

No gameplay logic.

---

# Scene Hierarchy

FarmWorld

Node2D

TerrainTileMap

CropTileMap

NavigationRegion2D

Buildings

Oddlings

Effects

WorldUI

Camera2D

---

Oddling

CharacterBody2D

AnimatedSprite2D

NavigationAgent2D

StateMachine

InteractionArea

SpeechBubble

Shadow

---

Crop

Node2D

Sprite2D

AnimationPlayer

Timer

Area2D

---

Market

Node2D

NPC

SellArea

InventoryUI

---

Barn

Node2D

Inventory

StorageDisplay

---

# Component Architecture

Oddlings are built from Components.

Oddling

MovementComponent

TaskComponent

MoodComponent

RelationshipComponent

AnimationComponent

SpeechComponent

Instead of one massive script.

---

# Data Architecture

Game Data

↓

Resources

↓

Managers

↓

Gameplay

↓

UI

Never store gameplay values inside UI.

---

# Resources

OddlingPersonality.tres

Contains

Speed

Diligence

Mischief

Jealousy

Favorite Task

Dialogue

Mood Modifiers

----------------------------------

CropData.tres

Contains

Name

Growth Time

Stages

Sell Price

Harvest Amount

Preferred Season

---

ItemData.tres

Contains

Icon

Description

Stack Size

Value

Category

---

# Communication

Use Signals.

Never call another system directly.

Example

Crop Harvested

↓

Signal

↓

InventoryManager

↓

EconomyManager

↓

UI

---

# AI Flow

Oddling Think

↓

Check Needs

↓

Find Tasks

↓

Score Tasks

↓

Choose Best Task

↓

Navigate

↓

Perform Task

↓

Celebrate

↓

Repeat

---

# Priority System

Emergency

↓

Assigned Job

↓

Nearby Help

↓

Relationship Event

↓

Idle

---

# Task Pipeline

Task Created

↓

Task Queue

↓

Task Assigned

↓

Task Accepted

↓

Task Executed

↓

Task Completed

↓

Task Removed

---

# Save Flow

Save Request

↓

Collect Managers

↓

Serialize Resources

↓

Write Save File

---

# Event Flow

Gameplay

↓

Signal

↓

Manager

↓

Signal

↓

UI

---

# Dependency Rules

Managers never depend on UI.

UI never contains gameplay logic.

Oddlings never know about Economy.

Economy never knows about AI.

Everything communicates through Events.

---

# Performance Rules

Avoid _process() unless required.

Prefer Timers.

Reuse Objects.

Pool Effects.

Avoid searching the scene tree every frame.

Cache references.

---

# Naming Convention

Classes

PascalCase

Variables

snake_case

Signals

snake_case

Resources

PascalCase

Folders

lowercase

---

# Future Expansion

The architecture should support:

Seasons

Weather

Pets

Decorations

Fishing

NPC Visitors

Festivals

Multiplayer

Mods

without major rewrites.

---

# Guiding Principles

Simple over clever.

Readable over short.

Reusable over duplicated.

Data-driven over hardcoded.

Signals over references.

Small focused scripts over giant classes.

Every system should be replaceable without affecting the rest of the game.