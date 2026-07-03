# Oddlings Farm - AI Behavior

Version: 2.0
Engine: Godot 4.7 Stable
Architecture: Utility AI + State Machine + NavigationAgent2D

---

# Purpose

This document defines how every Oddling thinks, makes decisions, reacts to the world, and executes tasks.

The objective is **believable behavior**, not perfect efficiency.

Players should feel like every Oddling has its own personality.

---

# AI Architecture

The AI system is divided into four independent layers.

```
World
      │
      ▼
Perception
      │
      ▼
Utility AI
      │
      ▼
State Machine
      │
      ▼
Movement
      │
      ▼
Animation
```

Each layer has a single responsibility.

---

# Layer 1 — Perception

Every few seconds the Oddling observes the world.

It gathers information such as

- Nearby crops
- Nearby friends
- Nearby rivals
- Available tasks
- Mood
- Harmony
- Fatigue
- Time of day
- Weather
- Buildings
- Current role

Perception never decides.

It only gathers data.

---

# Layer 2 — Utility AI

The Utility AI chooses WHAT to do.

Every possible action receives a score.

Example

```
Harvest Wheat

Base

80

Distance

-10

Favorite Task

+20

Friend Nearby

+5

Fatigue

-15

Final

80
```

The action with the highest score wins.

---

# Utility Actions

Current actions

Idle

Walk

Seed

Water

Harvest

Carry

Help Friend

Talk

Rest

Sleep

Celebrate

Future

Eat

Decorate

Fish

Cook

Play

Repair

---

# Utility Score Formula

Every action uses

```
Score

=

Base Priority

+

Personality

+

Relationship

+

Mood

+

Harmony

+

Environment

+

Task Bonus

-

Distance

-

Fatigue
```

Every modifier is configurable.

Never hardcode values.

---

# Personality System

Every Oddling owns a Personality Resource.

Example

```
Speed

0–100

Diligence

0–100

Kindness

0–100

Curiosity

0–100

Patience

0–100

Mischief

0–100

Jealousy

0–100

Energy

0–100

Social

0–100
```

Personalities modify utility scores.

Example

```
Kindness

90

↓

Helping score

+25
```

---

# Mood System

Mood changes continuously.

Possible moods

Happy

Calm

Focused

Excited

Lonely

Angry

Jealous

Tired

Embarrassed

Sad

Mood gradually returns toward Neutral.

---

# Needs System

Every Oddling has needs.

Current

Energy

Rest

Future

Hunger

Comfort

Fun

Friendship

Needs affect Utility AI.

Example

```
Energy

15%

↓

Rest

Score +70
```

---

# Relationship System

Each Oddling stores relationships.

```
Dictionary

OddlingID

↓

Relationship Value

0

Enemy

25

Dislike

50

Neutral

75

Friend

100

Best Friend
```

Relationships evolve naturally.

---

# Friendship

Friends

Prefer working together

Help each other

Talk often

Celebrate together

Increase Harmony

---

# Rivalry

Rivals

Avoid each other

Argue

Prank

Refuse help

Reduce Harmony

Rarely sabotage crops

---

# Memory System

Oddlings remember important events.

Example

Received Gift

Helped Friend

Ignored

Lost Argument

Won Argument

Destroyed Crop

Rare Harvest

Memories slowly fade.

Recent memories influence Utility scores.

---

# Decision Frequency

Perception

Every 0.5 seconds

Utility Calculation

Every 2 seconds

Movement

Every physics frame

Animation

Continuous

Relationship Update

Every 10 seconds

Harmony Update

Every 10 seconds

---

# State Machine

The State Machine executes the chosen action.

States

Idle

Walk

Think

Seed

Water

Harvest

Carry

Help

Talk

Rest

Sleep

Celebrate

Sulk

Only one state can be active.

The State Machine NEVER decides.

It only executes.

---

# State Flow

```
Idle

↓

Think

↓

Walk

↓

Perform Task

↓

Celebrate

↓

Idle
```

---

# Task System

TaskManager creates tasks.

Example

Plant Crop

Water Crop

Harvest Crop

Carry Item

Rest

Sleep

Talk

Oddlings never create tasks.

They choose from available tasks.

---

# Task Priority

Emergency

↓

Assigned Role

↓

Nearby Help

↓

Friend Request

↓

Idle Activity

---

# Movement

Movement uses NavigationAgent2D.

Oddlings avoid

Buildings

Locked land

Water

Other Oddlings

Movement should feel natural.

---

# Interruptions

High priority events interrupt current tasks.

Example

Current

Watering

↓

Friend Collapses (future)

↓

Help Friend

↓

Resume Watering

---

# Speech System

Speech is event driven.

Triggers

Greeting

Harvest

Gift

Argument

Celebration

Idle

Rare Discovery

Dialogue should be

Short

Funny

Memorable

Never repetitive.

---

# Idle Behaviors

Idle does NOT mean standing still.

Examples

Stretch

Look around

Watch butterflies

Talk

Hum

Sit

Dance

Water flowers

Observe crops

---

# Harmony Influence

High Harmony

Increase

Helping

Talking

Efficiency

Celebrations

Friendship

Decrease

Conflict

Pranks

Sulking

Low Harmony

Increase

Arguments

Pranks

Rest

Complaints

Decrease

Efficiency

Helping

---

# Random Events

Random behaviour adds life.

Examples

Wave

Smile

Yawn

Laugh

Stretch

Sit

Watch clouds

Pick flower

Look at birds

Random events should never interrupt critical work.

---

# Performance Rules

Never use expensive AI every frame.

Utility calculations must be timer based.

Reuse navigation paths when possible.

Avoid unnecessary allocations.

Cache references.

Never search the scene tree repeatedly.

---

# AI Communication

Everything communicates using signals.

Examples

task_assigned

task_completed

relationship_changed

mood_changed

harmony_changed

gift_received

No direct manager dependencies.

---

# Debug Features

Development tools

Show Current State

Show Current Utility Scores

Show Current Target

Show Relationship Values

Show Mood

Show Personality

Toggle AI

Visualize Navigation

These tools must be removable in release builds.

---

# Future Expansion

The AI architecture must support

Pets

Weather

Festivals

NPC Visitors

Children

Aging

Learning

Skill Progression

Fear

Dreams

Habits

Without redesigning the system.

---

# AI Principles

The player assigns work.

The Oddling chooses how to do it.

Personality influences decisions.

Relationships influence cooperation.

Mood influences priorities.

Harmony influences the whole farm.

No two Oddlings should behave exactly the same.

Watching the AI should be entertaining even when the player does nothing.

---

# Final Design Goal

A player should eventually say:

> "I know exactly how Pebble will react."

not because it is scripted,

but because Pebble has developed a consistent personality through the simulation.