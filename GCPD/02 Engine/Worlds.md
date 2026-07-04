# Worlds

Version: 1.0

---

# Purpose

A World defines the overall environment, atmosphere, and identity of a game.

Rather than configuring every Scene individually, creators can use a World to establish a consistent look and feel across multiple Scenes.

Worlds help creators quickly build games with a recognizable style while keeping projects organized.

---

# Overview

Every Project may contain one or more Worlds.

A World contains settings and assets that are shared across the Scenes that use it.

Examples include:

- Backgrounds
- Sky
- Lighting
- Ambient effects
- Gravity
- Environment settings

A World creates the feeling of a place rather than a single level.

---

# Design Goals

Worlds should:

- Be easy to understand.
- Encourage creativity.
- Create visual consistency.
- Reduce repetitive setup.
- Be reusable across multiple Scenes.

---

# World Themes

Version 1 includes a collection of official Worlds.

Examples include:

- Forest
- Desert
- Snow
- Castle
- Space
- Underwater
- Dungeon

Each World provides creators with a strong visual starting point while remaining fully customizable.

---

# World Settings

A World may define settings such as:

- Background
- Sky
- Ambient effects
- Gravity
- Default lighting
- Default camera settings

Scenes may inherit these settings while allowing individual customization when needed.

---

# World Assets

Every World may include themed assets.

Examples include:

- Trees
- Rocks
- Buildings
- Decorations
- Platforms
- Characters
- Interactive Objects

Using themed assets helps creators build cohesive games more quickly.

---

# Applying a World

Creators can assign a World to a Scene.

Once applied, the Scene uses the World's shared settings and available assets.

Changing a World updates every Scene using that World where applicable.

---

# World Library

Projects contain a World Library.

The World Library allows creators to:

- View Worlds.
- Create new Worlds.
- Rename Worlds.
- Duplicate Worlds.
- Delete unused Worlds.
- Switch between Worlds.

The library acts as the central place for managing environments within a Project.

---

# Creating a Custom World

Creators are encouraged to create their own Worlds.

A custom World may include:

- A unique background.
- Custom decorations.
- Modified environment settings.
- Personalized themes.

Custom Worlds allow creators to develop a unique artistic identity for their games.

---

# Reusability

Worlds are reusable.

The same World can be used across multiple Scenes within a Project.

This promotes consistency and reduces repetitive work.

---

# Relationship with Scenes

A Scene represents a playable area.

A World represents the environment surrounding that area.

Multiple Scenes may belong to the same World while containing completely different gameplay.

Example:

Forest World

- Forest Entrance
- Forest Village
- Forest Cave

Each Scene is unique, but all share the same overall identity.

---

# Relationship with Objects

Objects exist inside Scenes.

Worlds provide the environment those Objects exist within.

Changing a World should never change the purpose or behavior of individual Objects.

---

# User Experience

Creators should think:

"I want my game to take place in a snowy mountain."

rather than:

"I need to configure backgrounds, lighting, gravity, and decorations separately."

Worlds simplify environmental design into one approachable concept.

---

# Version 1 Scope

Version 1 includes:

- Official Worlds.
- Custom Worlds.
- World Library.
- World assignment.
- Shared environment settings.
- Reusable Worlds.

---

# Future Expansion

Future versions may introduce:

- Dynamic weather.
- Day and night cycles.
- Seasonal variations.
- World transitions.
- Community-created Worlds.
- Downloadable World packs.

These additions should build upon the same reusable philosophy established in Version 1.

---

# Related Documents

- Engine Overview.md
- Objects.md
- Scene Editor.md
- Playground.md
- Templates.md

---

# Guiding Principle

Worlds should help creators establish the identity of their games while keeping environmental design simple, reusable, and inspiring.