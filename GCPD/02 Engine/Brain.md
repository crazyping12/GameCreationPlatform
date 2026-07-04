# Brain

Version: 1.0

---

# Purpose

The Brain controls how an Object thinks and responds to the world around it.

While Skills define what an Object is capable of doing, the Brain decides when and why those abilities are used.

The Brain is the platform's visual logic system, allowing creators to build gameplay without traditional programming.

---

# Overview

Every interactive Object may have a Brain.

The Brain listens for events, checks conditions, and performs actions.

Creators build logic visually by connecting simple ideas together.

The goal is to make game logic approachable, understandable, and enjoyable to create.

---

# Design Goals

The Brain should:

- Be easy to understand.
- Eliminate the need for coding.
- Encourage experimentation.
- Scale from simple to complex behaviors.
- Remain visually organized.
- Feel approachable for beginners.

---

# Core Concept

Every Brain follows the same basic pattern.

```
Event

↓

Condition (Optional)

↓

Action
```

Examples:

- When the player touches a coin → Collect it.
- When the button is clicked → Open the door.
- When health reaches zero → End the game.

This simple structure should remain consistent throughout the platform.

---

# Events

Events are things that happen during gameplay.

Examples include:

- Game Starts
- Object Clicked
- Object Touched
- Key Pressed
- Timer Finished
- Information Changed
- Object Spawned

Events begin the flow of logic.

---

# Conditions

Conditions determine whether an action should happen.

Examples include:

- Health is greater than zero.
- Coin count equals ten.
- Door is unlocked.
- Player is nearby.

Conditions are optional.

Some events perform actions immediately without checking a condition.

---

# Actions

Actions tell the Object what to do.

Examples include:

- Move
- Jump
- Play Animation
- Change Information
- Spawn Object
- Destroy Object
- Show Message
- Play Sound Effect

Actions often make use of Skills attached to the Object.

---

# Brain and Skills

Skills define abilities.

Brains decide when to use those abilities.

For example:

A Bird Object has:

- Fly Skill
- Rotate Skill

Its Brain decides:

- When the game starts, begin flying.
- When reaching the edge of the screen, turn around.

Keeping these responsibilities separate makes each system easier to understand.

---

# Brain and Information

Brains can read and modify Information.

Examples include:

- Increase score.
- Reduce health.
- Set speed to zero.
- Reset timer.

Information allows the same Brain to behave differently depending on the values being used.

---

# Brain Editor

The Brain is edited visually.

Creators build logic using connected blocks or nodes rather than writing code.

The interface should:

- Be clean.
- Be easy to navigate.
- Clearly show the flow of logic.
- Encourage experimentation.

Complex logic should be built by combining simple pieces.

---

# Reusability

Brains may be reused across multiple Objects.

A reusable Brain allows creators to quickly apply common behaviors to different Objects.

If needed, a Brain can be duplicated and customized independently.

---

# Error Prevention

The Brain editor should help creators avoid mistakes.

Examples include:

- Preventing invalid connections.
- Highlighting incomplete logic.
- Providing helpful explanations.
- Offering clear error messages.

The goal is to guide rather than frustrate.

---

# Testing

Creators should be able to immediately test Brain changes in the Playground.

Fast testing encourages experimentation and helps creators understand cause and effect.

---

# User Experience

The Brain should make creators think about ideas rather than programming.

Instead of asking:

"How do I code this?"

Creators should ask:

"What do I want this Object to do?"

---

# Version 1 Scope

Version 1 includes:

- Event system.
- Condition system.
- Action system.
- Visual Brain editor.
- Reusable Brains.
- Brain duplication.
- Playground integration.

---

# Future Expansion

Future versions may introduce:

- Custom events.
- State machines.
- Behavior templates.
- AI behavior packs.
- Community Brain library.
- Advanced debugging tools.

These additions should extend the Brain system without increasing unnecessary complexity.

---

# Related Documents

- Engine Overview.md
- Objects.md
- Skills.md
- Information.md

---

# Guiding Principle

The Brain should make game logic feel visual, understandable, and creative rather than technical.