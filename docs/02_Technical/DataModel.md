# Oddlings Farm - Data Model

Version: 1.0

Purpose

Defines every Resource, data object and persistent model used in the game.

Game logic reads and writes these Resources.

Never hardcode gameplay values inside scripts.

---

# Resource Architecture

Game

↓

Resources

↓

Managers

↓

Gameplay

↓

UI

---

# OddlingData

Resource

Stores

id

name

personality

appearance

speed

energy

mood

role

current_task

home_position

favorite_item

favorite_task

relationships

memories

statistics

Future

birthday

level

experience

skills

---

# PersonalityData

Resource

speed

diligence

kindness

mischief

jealousy

curiosity

patience

social

energy

dialogue_pool

favorite_task

favorite_item

---

# CropData

Resource

id

crop_name

icon

growth_time

growth_stages

sell_price

buy_price

harvest_amount

season

rarity

color

description

---

# ItemData

Resource

id

name

icon

category

stack_size

value

description

usable

giftable

---

# BuildingData

Resource

id

name

sprite

cost

unlock_level

size

description

build_time

---

# DecorationData

Resource

id

name

sprite

cost

category

beauty_points

---

# RelationshipData

Resource

oddling_a

oddling_b

friendship

trust

rivalry

last_interaction

---

# TaskData

Resource

task_type

priority

target

assigned_to

status

start_time

completion_time

reward

---

# InventoryData

Resource

items

capacity

coins

storage_level

---

# HarmonyData

Resource

current_value

bonus

penalty

history

---

# SaveData

Contains

World

Oddlings

Buildings

Inventory

Economy

Harmony

Relationships

Settings

---

# Rules

Resources contain only data.

No gameplay logic.

No UI logic.

No scene references.

Everything must be serializable.

---

# Future Resources

WeatherData

FestivalData

QuestData

NPCData

PetData

AchievementData

SettingsData

StatisticsData