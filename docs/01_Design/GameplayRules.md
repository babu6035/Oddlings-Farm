# Oddlings Farm - Gameplay Rules

Version: 1.0

Engine: Godot 4.7 Stable

---

# Purpose

This document defines the gameplay rules of Oddlings Farm.

It answers:

- How the game works
- What the player can do
- What Oddlings can do
- How progression works
- How systems interact

These rules should remain consistent throughout development.

---

# Core Philosophy

The player is a caretaker, not a worker.

The player creates conditions for success.

Oddlings perform all farming activities.

Watching the farm operate is part of the gameplay.

There are no fail states.

Progress is always possible.

---

# Core Gameplay Loop

Player assigns work

↓

Oddlings perform tasks

↓

Crops grow

↓

Oddlings harvest

↓

Harvest stored in Barn

↓

Player sells crops

↓

Player earns coins

↓

Unlock new land

↓

Summon new Oddlings

↓

Repeat

---

# Player Rules

The player CAN

- Walk around the farm
- Open menus
- Assign Oddling roles
- Assign work zones
- Expand land
- Summon Oddlings
- Build structures
- Give gifts
- Sell crops
- Decorate the farm

The player CANNOT

- Plant crops
- Water crops
- Harvest crops
- Carry items
- Perform Oddling jobs

---

# Oddling Rules

Every Oddling must always have:

- Personality
- Mood
- Current task
- Relationship values
- Assigned role

Oddlings make their own decisions within the player's assigned role.

---

# Roles

Every Oddling has ONE active role.

Seeder

Plants crops.

Waterer

Waters planted crops.

Harvester

Harvests mature crops.

Carrier

Carries harvested crops to the Barn or Market.

Future Roles

- Builder
- Forager
- Cleaner
- Cook
- Fisher

---

# Task Rules

Tasks are generated automatically.

Examples

Plant Crop

Water Crop

Harvest Crop

Carry Harvest

Sleep

Talk

Help Friend

Oddlings choose the highest-priority valid task.

---

# Crop Rules

Every crop has:

Seed Stage

Growing Stage

Mature Stage

Harvest Stage

Harvested State

A crop requires watering before growing.

Harvested crops disappear until replanted.

Different crops have different growth times and sell values.

---

# Farm Rules

The farm is divided into zones.

Zones are unlocked by purchasing adjacent land.

Oddlings only work in assigned zones unless helping another Oddling.

Buildings occupy farm tiles.

Decorations do not block movement.

---

# Harmony Rules

Harmony ranges from:

0 → 100

Harmony affects:

Work speed

Harvest yield

Mood

Relationship growth

Special events

Harmony Levels

90–100

Blissful

Bonus harvests

Oddlings dance and sing

65–89

Peaceful

Normal gameplay

40–64

Neutral

Slight efficiency loss

20–39

Tense

Pranks become more common

0–19

Crisis

Oddlings stop working

Some crops may be sabotaged

---

# Mood Rules

Every Oddling has a mood.

Mood changes because of:

Friendships

Arguments

Working too long

Receiving gifts

Resting

Weather (future)

Festivals (future)

Mood influences Harmony.

---

# Relationship Rules

Every pair of Oddlings has a relationship value.

Range

0–100

High values

Friends

Help each other

Work faster nearby

Positive dialogue

Low values

Arguments

Pranks

Jealousy

Avoid each other

Relationship values change over time.

---

# Personality Rules

Every Oddling has unique personality traits.

Examples

Speed

Diligence

Mischief

Jealousy

Patience

Kindness

Personality influences task selection and behaviour.

Personalities never change completely but can evolve slightly through gameplay.

---

# Economy Rules

Coins are the primary currency.

Coins are earned by:

Selling crops

Selling rare items

Festival rewards

Future quests

Coins are spent on:

Land

Summoning

Buildings

Decorations

Gifts

Premium seeds

---

# Market Rules

The Market opens once per day.

Prices fluctuate daily.

Selling large quantities of one crop lowers its price temporarily.

Rare crops maintain higher value.

---

# Summoning Rules

Oddlings are summoned using Summon Seeds.

Every summoned Oddling is unique.

Randomized attributes include:

Name

Color

Personality

Skill Affinities

Dialogue

Favorite items

Summoning cost increases gradually.

---

# Building Rules

Buildings unlock new gameplay features.

Examples

Barn

Market

Rest Hut

Future Greenhouse

Future Workshop

Buildings are permanent.

Players can move buildings later.

---

# Progression Rules

Progression is additive.

The player never loses progress.

Progress comes from:

New Oddlings

New land

New crops

New buildings

Better Harmony

New decorations

Unlockable systems

---

# Time Rules

One game day consists of:

Morning

Afternoon

Evening

Night

Certain activities only occur during specific times.

Example

Market opens during Afternoon.

Oddlings sleep at Night.

---

# Weather Rules (Future)

Possible weather:

Sunny

Rain

Wind

Fog

Snow

Weather affects crop growth and Oddling mood.

Weather never destroys player progress.

---

# Failure Rules

There is NO game over.

Players cannot lose the farm.

Mistakes create stories instead of punishment.

Recovery should always be possible.

---

# Random Events

Examples

Rare mushroom discovered

Two Oddlings become friends

Oddling prank

Travelling merchant

Falling star

Lost treasure

Events should add charm rather than stress.

---

# Balancing Rules

Relaxation is more important than optimization.

Players should feel rewarded for thoughtful planning.

No mechanic should require constant micromanagement.

Idle observation should always be enjoyable.

---

# Design Principles

Every gameplay feature must support at least one of these goals:

✔ Watching the farm

✔ Caring about Oddlings

✔ Building relationships

✔ Expanding the farm

✔ Creating emergent stories

If a feature does not strengthen these pillars, reconsider adding it.

---

# Future Expansion

The rules should support future additions without redesigning the game.

Possible future systems:

- Seasons
- Pets
- Fishing
- Cooking
- Festivals
- NPC visitors
- Quests
- Mod support
- Multiplayer trading

---

# Final Principle

The player should finish each session feeling:

"I can't wait to see what my Oddlings do tomorrow."

Not:

"I finished my chores."