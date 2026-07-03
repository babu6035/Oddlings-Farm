# Oddlings Farm - Save System

Version: 1.0

Engine: Godot 4.7 Stable

Save Format: JSON (Prototype) → Binary/Compressed (Release)

---

# Purpose

This document defines how game progress is saved and loaded.

Goals

• Reliable
• Fast
• Versioned
• Easy to debug
• Future-proof
• Backward compatible

The Save System must support adding new features without breaking old save files.

---

# Save Philosophy

The Save System should save the world state, not the scene tree.

Scenes are rebuilt from saved data.

Resources are reconstructed during loading.

Never serialize scene nodes directly.

---

# Save Manager

Autoload

SaveManager.gd

Responsibilities

- Save game
- Load game
- Auto Save
- Backup Saves
- Version checking
- Data migration

---

# Save Slots

Support

Slot 1

Slot 2

Slot 3

Future

Unlimited save slots

Cloud Save

---

# Save Structure

Save File

├── Metadata
├── World
├── Player
├── Oddlings
├── Crops
├── Inventory
├── Economy
├── Harmony
├── Relationships
├── Buildings
├── Decorations
├── Settings

---

# Metadata

Contains

Save Version

Game Version

Player Name

Farm Name

Play Time

Current Day

Current Season

Date Saved

Thumbnail (Future)

---

# World Data

Save

Current Day

Current Time

Season

Weather

Unlocked Land

Map Seed

World Events

---

# Player Data

Save

Coins

Unlocked Features

Completed Tutorials

Current Camera Position

Settings

Statistics

---

# Oddling Data

Every Oddling stores

Unique ID

Name

Personality Resource

Mood

Energy

Assigned Role

Current Task

Current Position

Friendships

Memories

Skill Levels (Future)

Appearance

Color

Animation State

---

# Crop Data

Every crop stores

Unique ID

Crop Type

Tile Position

Growth Stage

Growth Timer

Watered

Planted By

Harvest Ready

---

# Inventory

Store

Items

Quantity

Barn Inventory

Rare Items

Tools (Future)

---

# Economy

Store

Current Coins

Market Prices

Daily Price Modifier

Unlocked Crops

Unlocked Buildings

---

# Harmony

Store

Current Harmony

Harmony History (Optional)

Current Buffs

Current Debuffs

---

# Relationships

Store

Oddling A

Oddling B

Relationship Value

Friendship Level

Last Interaction

---

# Buildings

Store

Type

Tile Position

Rotation

Upgrade Level

Custom Name (Future)

---

# Decorations

Store

Decoration Type

Position

Rotation

Variation

---

# Game Settings

Store

Music Volume

SFX Volume

Language

Window Mode

Resolution

Accessibility

---

# Auto Save

Trigger

End of Day

Manual Save

Settings Change

Future

Every 5 Minutes (Optional)

Never autosave during critical gameplay events.

---

# Save File Example

{
    "version": "1.0",
    "day": 5,
    "coins": 250,
    "harmony": 82,
    "oddlings": [],
    "crops": [],
    "inventory": {}
}

---

# Unique IDs

Every persistent object must have an ID.

Example

Oddling

ODD_0001

Crop

CRP_0245

Building

BLD_0007

Decoration

DEC_0132

IDs never change.

---

# Loading Process

Load Save

↓

Validate Version

↓

Load World

↓

Spawn Buildings

↓

Spawn Crops

↓

Spawn Oddlings

↓

Restore Relationships

↓

Restore Harmony

↓

Restore Inventory

↓

Restore UI

↓

Resume Gameplay

---

# Save Versioning

Every save includes

Save Version

Example

1.0

1.1

1.2

If versions differ

Run migration before loading.

Never crash because of an older save.

---

# Backup Saves

When saving

Current Save

↓

Backup Save

↓

Write New Save

↓

Verify

If save fails

Restore Backup

---

# Error Handling

If save file is corrupted

Show warning

Restore latest backup

If backup unavailable

Create new game

Never crash.

---

# Performance

Save only necessary data.

Do not save scene nodes.

Do not save temporary variables.

Avoid duplicate data.

Keep save files small.

---

# Future Features

Cloud Saves

Steam Cloud

Compression

Encryption

Cross Platform Saves

Photo Thumbnails

Achievements

Statistics

---

# Debug Tools

Developer commands

Force Save

Force Load

Validate Save

Print Save Size

Export Save JSON

Import Save JSON

Reset Save

---

# Testing Checklist

✓ Save while many Oddlings exist

✓ Save during crop growth

✓ Save after market sale

✓ Save after land expansion

✓ Save during rain

✓ Load multiple save slots

✓ Load previous versions

✓ Recover corrupted save

---

# Design Principles

Only save what cannot be recreated.

Everything else should be rebuilt during loading.

The Save System should remain independent from gameplay systems.

Managers provide data to SaveManager.

SaveManager never owns gameplay logic.

---

# Final Principle

A player should always be able to quit the game at any time and continue later without losing progress or breaking the simulation.