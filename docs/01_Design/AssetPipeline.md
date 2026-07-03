# Oddlings Farm - Asset Pipeline

Version: 1.0

Engine: Godot 4.7 Stable

---

# Purpose

This document defines the complete asset creation workflow.

Every asset should follow this pipeline.

The goal is consistency.

---

# Asset Workflow

Idea

↓

Concept Sketch

↓

Pixel Art

↓

Animation

↓

Export PNG

↓

Import into Godot

↓

Configure Import Settings

↓

Create Scene

↓

Testing

↓

Git Commit

---

# Folder Structure

assets/

characters/

oddlings/

animations/

portraits/

crops/

terrain/

tilesets/

buildings/

objects/

decorations/

ui/

icons/

buttons/

panels/

fonts/

audio/

music/

ambient/

sfx/

particles/

references/

---

# Character Pipeline

Sketch

↓

Base Sprite

↓

Color

↓

Idle Animation

↓

Walk

↓

Work

↓

Carry

↓

Sleep

↓

Celebrate

↓

Export

↓

Import

↓

Scene Setup

---

# Crop Pipeline

Concept

↓

Growth Stage 1

↓

Stage 2

↓

Stage 3

↓

Ready

↓

Harvested

↓

Import

↓

Create Crop Resource

↓

Testing

---

# Sprite Rules

PNG

Transparent Background

Pixel Perfect

No Anti Aliasing

Power of Two only when needed

---

# Animation Rules

AnimationPlayer

One animation per action

Keep frame timing consistent

Idle

6–8 Frames

Walk

8 Frames

Work

8 Frames

Celebrate

6 Frames

Sleep

4 Frames

---

# Import Settings

Texture Filter

Nearest

Mipmaps

Disabled

Repeat

Disabled

Compression

Lossless

Always verify after import.

---

# Naming Convention

Sprites

spr_oddling_idle.png

spr_turnip_stage1.png

Tiles

tile_grass_01.png

Animations

anim_idle.tres

Scenes

oddling.tscn

Scripts

oddling.gd

Resources

turnip_data.tres

Folders

lowercase

---

# Version Control

Commit after every completed asset.

Example

feat: add carrot crop sprites

feat: animate Pebble idle

fix: improve tree tiles

---

# Asset Checklist

Before importing

□ Correct dimensions

□ Transparent background

□ Pixel perfect

□ Correct filename

□ Correct folder

□ Animation complete

□ Palette matches project

□ Exported as PNG

Before committing

□ Imported correctly

□ Pivot verified

□ Animation tested

□ Scene tested

□ Git commit

---

# Asset Ownership

Every asset must have

Source file

Exported PNG

Godot scene (if needed)

Associated Resource (if needed)

Never edit exported PNG directly.

Always edit the original source file.

---

# Future Expansion

Seasonal variants

Festival decorations

Weather variants

Alternative skins

Localization assets

DLC content

The pipeline should support expansion without reorganization.

---

# Final Principle

Every asset should be easy to find, easy to replace, and easy to reuse.

A new developer should understand the asset structure within minutes.