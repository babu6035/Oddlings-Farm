# Oddlings Farm - Coding Standards

Version: 1.0

Engine: Godot 4.7 Stable

Language: GDScript 2.0

---

# Purpose

This document defines the coding standards for Oddlings Farm.

Every script should follow these rules to ensure the codebase remains:

- Readable
- Modular
- Reusable
- Easy to debug
- Easy to test
- Easy to extend

Consistency is more important than personal preference.

---

# General Principles

Follow SOLID principles where appropriate.

Prefer composition over inheritance.

Avoid code duplication.

Keep scripts focused on a single responsibility.

Write code that another developer can understand six months later.

Optimize for readability before optimization.

Never sacrifice maintainability for cleverness.

---

# Script Responsibilities

Each script should have only one responsibility.

✅ Good

OddlingMovement.gd

OddlingMood.gd

TaskManager.gd

Crop.gd

❌ Bad

Oddling.gd containing:

- Movement
- AI
- Inventory
- Animation
- Saving
- Audio
- UI

---

# File Organization

Scripts

res://scripts/

Scenes

res://scenes/

Resources

res://resources/

Autoloads

res://scripts/autoload/

Components

res://scripts/components/

Managers

res://scripts/managers/

Utilities

res://scripts/utilities/

---

# Naming Convention

## Classes

PascalCase

Example

Oddling

Crop

HarmonyManager

TaskManager

---

## Variables

snake_case

Example

current_task

move_speed

friendship_level

---

## Functions

snake_case

Example

find_task()

update_mood()

harvest_crop()

---

## Signals

snake_case

Example

crop_harvested

task_completed

harmony_changed

---

## Constants

UPPER_CASE

Example

MAX_HARMONY

DEFAULT_SPEED

MAX_RELATIONSHIP

---

## Enums

PascalCase

Example

enum TaskType

enum MoodState

---

# Type Safety

Always use typed GDScript.

Example

```gdscript
var speed: float = 120.0

var target: Node2D

var crops: Array[Crop]

var relationships: Dictionary
```

Avoid Variant unless absolutely necessary.

---

# Export Variables

Always group exported variables.

Example

```gdscript
@export_group("Movement")

@export var speed: float = 100.0

@export var acceleration: float = 500.0

@export_group("Animation")

@export var idle_animation := "idle"
```

---

# Signals

Prefer Signals over direct references.

Example

Crop

↓

signal harvested

↓

InventoryManager

↓

EconomyManager

↓

UI

Avoid

```gdscript
inventory.add_crop()
economy.add_money()
ui.refresh()
```

inside Crop.gd.

---

# Scene References

Use

```gdscript
@onready var animation = $AnimatedSprite2D
```

Avoid

```gdscript
get_node("AnimatedSprite2D")
```

inside _process().

Cache references once.

---

# Magic Numbers

Never hardcode values.

❌

```gdscript
speed = 97
```

✅

```gdscript
const DEFAULT_SPEED := 100.0
```

or use Resources.

---

# Resources

Game balancing belongs inside Resources.

Examples

OddlingPersonality.tres

CropData.tres

ItemData.tres

Do not hardcode gameplay values inside scripts.

---

# Comments

Comment WHY.

Not WHAT.

Bad

```gdscript
# Move player

position += velocity
```

Good

```gdscript
# Prevent Oddlings from walking outside unlocked land.
```

---

# Function Size

Target

10–30 lines

Maximum

50 lines

If longer

Split into smaller functions.

---

# Script Size

Target

150–300 lines

Maximum

500 lines

If larger

Split into Components.

---

# Deep Nesting

Avoid

```gdscript
if

 if

  if

   if
```

Return early instead.

Example

```gdscript
if task == null:
    return

execute_task()
```

---

# State Machines

Every gameplay object with multiple behaviours should use a state machine.

Oddling

Idle

Walking

Seeding

Watering

Harvesting

Carrying

Sleeping

Talking

Sulking

Avoid large if/else chains.

---

# Data Ownership

Gameplay data belongs in Managers or Resources.

UI only displays information.

Example

HarmonyManager

Stores harmony.

UI

Displays harmony.

Never store gameplay values inside UI.

---

# Communication

Preferred order

Signals

↓

Managers

↓

Components

↓

Direct references

Avoid circular dependencies.

---

# Performance

Avoid _process() unless required.

Use Timers where possible.

Cache references.

Avoid repeated get_node() calls.

Avoid searching the scene tree every frame.

Object pool frequently spawned effects.

---

# Error Handling

Validate inputs.

Check for null references.

Use assertions during development.

Fail gracefully.

---

# Logging

Use

```gdscript
print_debug()
push_warning()
push_error()
```

Remove unnecessary debug logs before release.

---

# Documentation

Every public script should include

Purpose

Dependencies

Signals

Public methods

Future extension notes

---

# Git Workflow

One feature per commit.

Example

feat: add crop growth system

fix: resolve oddling navigation bug

refactor: split task manager into components

Avoid massive commits.

---

# AI Development Rules

When generating code with Claude:

Never rewrite existing architecture.

Never rename public APIs without approval.

Always follow this document.

Reuse existing systems before creating new ones.

Prefer extending over replacing.

Generate production-ready code.

Avoid placeholders unless requested.

Explain architectural decisions briefly.

---

# Definition of Done

A feature is complete only if it:

✓ Follows naming conventions

✓ Uses typed GDScript

✓ Has no duplicated logic

✓ Uses signals appropriately

✓ Is modular

✓ Is documented

✓ Can be extended

✓ Builds without errors

✓ Fits the existing architecture

---

# Final Principle

Write code that future-you will enjoy maintaining.

Every new script should feel like it belongs naturally in the project.