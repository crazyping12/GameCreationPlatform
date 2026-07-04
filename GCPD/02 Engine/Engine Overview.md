# Engine Overview

Version: 1.0

---

# Purpose

The Engine provides the creative foundation of the Game Creation Platform.

Unlike traditional game engines, the purpose of this engine is not to expose technical complexity.

Its purpose is to help creators build games through simple, understandable building blocks that grow with their knowledge.

The engine should always feel approachable while remaining flexible enough to create a wide variety of games.

---

# Overview

Everything a creator builds is constructed from a small number of reusable systems.

Rather than learning programming concepts directly, creators combine these systems to create interactive experiences.

Version 1 is built around five core systems:

- Objects
- Skills
- Brain
- Information
- Worlds

These systems work together to create every game.

---

# Design Philosophy

The engine follows several principles.

## Learn Once, Use Everywhere

Every concept should remain consistent throughout the platform.

Once creators understand a system, they should immediately recognize it in every project.

---

## Build From Simple Pieces

Complex games should emerge naturally by combining simple systems.

The engine should never require creators to think like programmers.

---

## Reuse Before Rebuild

Creators should be encouraged to reuse their work.

Objects, Skills, and other reusable elements should make creating larger projects easier over time.

---

## Immediate Feedback

Every change should be easy to test.

Creators should never feel disconnected from the results of their actions.

The Playground exists to make experimentation immediate.

---

# Core Engine Systems

## Objects

Objects are everything placed into a Scene.

Characters, platforms, decorations, enemies, doors, buttons, collectibles, and many other elements are all Objects.

Objects represent the visible and interactive parts of every game.

---

## Skills

Skills define what Objects can do.

Examples include:

- Jump
- Move
- Follow
- Collect
- Rotate
- Animate

Skills are reusable.

Multiple Objects may share the same Skill.

---

## Brain

Brains define decision making.

They answer questions such as:

- What happens when something is touched?
- What should happen after a timer ends?
- When should an enemy chase the player?

Brains allow creators to build gameplay visually.

---

## Information

Information stores values used by the game.

Examples include:

- Health
- Coins
- Speed
- Score
- Timer

Information allows creators to personalize gameplay without changing engine behavior.

The creator-facing interface uses the term **Information** because it is more approachable than "Variables."

---

## Worlds

Worlds define the environment surrounding gameplay.

A World may provide:

- Theme
- Background
- Environment
- Lighting
- Atmosphere
- Shared settings

Worlds help give every game its own identity.

---

# Relationships

The five systems work together.

```
World

↓

Scene

↓

Objects

↓

Skills

↓

Brain

↓

Information

↓

Playable Game
```

Every playable project is ultimately built from these relationships.

---

# Reusability

The engine encourages creators to build reusable content.

Examples include:

- Reusing a Skill across many Objects.
- Using the same Character in multiple Projects.
- Applying a World to different games.
- Saving templates for future use.

Reusability reduces repetitive work while encouraging experimentation.

---

# Progressive Learning

Creators are not introduced to every engine system immediately.

The Creator Journey gradually teaches:

Objects

↓

Skills

↓

Information

↓

Brain

↓

Worlds

Each concept builds naturally upon the previous one.

---

# Creator Experience

The engine should never feel intimidating.

Creators should think in terms of ideas such as:

"I want this character to jump."

instead of

"I need to write movement logic."

The engine exists to translate creative intentions into interactive experiences.

---

# Version 1 Scope

Version 1 includes:

- Objects
- Skills
- Brain
- Information
- Worlds
- Playground integration
- Scene editing
- Project saving

These systems provide everything required to build complete beginner-friendly games.

---

# Future Expansion

Future versions may introduce additional systems such as:

- Physics extensions
- Advanced animation tools
- Dialogue systems
- Inventory systems
- Multiplayer support
- AI behaviors
- Community asset packages

These additions should extend the existing engine rather than replacing its core principles.

---

# Related Documents

- Objects.md
- Skills.md
- Brain.md
- Information.md
- Worlds.md
- Scene Editor.md
- Playground.md

---

# Guiding Principle

The engine should make creators think about **ideas** rather than **implementation**.

Every system exists to transform imagination into playable experiences.