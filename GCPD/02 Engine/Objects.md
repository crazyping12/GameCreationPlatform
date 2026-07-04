# Objects

Version: 1.0

---

# Purpose

Objects are the fundamental building blocks of every game created within the Game Creation Platform.

Everything placed into a Scene is an Object.

Whether it is a character, platform, tree, enemy, decoration, collectible, or button, every interactive or visual element in a game is represented as an Object.

Objects provide the foundation upon which all gameplay is built.

---

# Overview

Creators build games by placing and configuring Objects inside Scenes.

An Object represents a single entity within the game world.

Objects may be visual, interactive, decorative, or functional.

By themselves, Objects simply exist within a Scene.

Their behavior is defined by Skills, Brains, and Information.

---

# Design Goals

Objects should:

- Be simple to understand.
- Be easy to place.
- Be easy to edit.
- Be reusable.
- Encourage experimentation.
- Support a wide variety of game genres.

---

# Object Types

Version 1 supports many types of Objects, including:

- Characters
- Enemies
- Platforms
- Decorations
- Trees
- Buildings
- Doors
- Buttons
- Collectibles
- Obstacles
- Spawn Points
- Interactive Items

All Objects are treated consistently regardless of their purpose.

---

# Placing Objects

Creators add Objects to a Scene using the Object Library.

Objects can be:

- Dragged into the Scene.
- Positioned visually.
- Duplicated.
- Deleted.
- Moved freely.

Object placement should feel immediate and intuitive.

---

# Selecting Objects

Selecting an Object allows the creator to edit it.

Only one Object is selected by default.

If supported, creators may also select multiple Objects for group editing.

The selected Object should always be visually highlighted.

---

# Object Properties

Every Object contains editable properties.

Examples include:

- Name
- Position
- Rotation
- Scale
- Visibility
- Layer
- Tags (future)

Properties should be presented clearly and grouped logically.

---

# Object Appearance

Creators can customize an Object's appearance through its available assets and visual settings.

Examples include:

- Sprite
- Animation
- Color (when supported)
- Size
- Orientation

Visual customization should never require programming.

---

# Object Organization

Scenes may contain many Objects.

To keep projects organized, creators should be able to:

- Rename Objects.
- Duplicate Objects.
- Delete Objects.
- Organize Objects into layers.

Organization should remain simple and approachable.

---

# Skills

Objects gain abilities through Skills.

Examples include:

- Jump
- Move
- Rotate
- Follow
- Collect
- Animate

Multiple Objects may share the same Skill.

This encourages reuse and consistency.

---

# Brain

Objects become interactive through their Brain.

The Brain determines how an Object responds to events and makes decisions.

Examples include:

- Follow the player.
- Open when clicked.
- Patrol between two points.
- Disappear after being collected.

Brains define behavior without requiring traditional programming.

---

# Information

Objects may store Information used during gameplay.

Examples include:

- Health
- Speed
- Damage
- Coins
- Score Value
- Jump Height

Information allows creators to customize gameplay without changing behavior logic.

---

# Relationships

Objects work together with the engine's other systems.

```
Scene

↓

Object

↓

Skills

↓

Brain

↓

Information

↓

Gameplay
```

Each system contributes a different aspect of the Object's functionality.

---

# Editing Workflow

A typical workflow for editing an Object is:

1. Select the Object.
2. Adjust its properties.
3. Add or edit Skills.
4. Configure its Brain.
5. Modify Information.
6. Test the result in the Playground.

This workflow should remain consistent throughout the platform.

---

# Reusability

Objects are designed to be reusable.

Creators should be able to:

- Duplicate Objects.
- Copy and paste Objects.
- Reuse Objects across Scenes.
- Save Objects as part of Templates (future).

Reusability reduces repetitive work and encourages experimentation.

---

# User Experience

Working with Objects should feel natural.

Creators should focus on what they want to build rather than how the engine works.

Every Object should feel like a tangible part of the game world.

---

# Version 1 Scope

Version 1 includes:

- Object placement.
- Object selection.
- Object editing.
- Object duplication.
- Object deletion.
- Object properties.
- Skills integration.
- Brain integration.
- Information integration.
- Layer support.

---

# Future Expansion

Future versions may introduce:

- Object groups.
- Prefabs.
- Nested Objects.
- Advanced visual customization.
- Object inheritance.
- Community Object libraries.

These additions should extend the Object system while preserving its simplicity.

---

# Related Documents

- Engine Overview.md
- Skills.md
- Brain.md
- Information.md
- Scene Editor.md

---

# Guiding Principle

Objects should be simple to create, simple to understand, and powerful when combined with the rest of the engine.