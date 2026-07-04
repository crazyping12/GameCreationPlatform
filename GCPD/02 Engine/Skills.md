# Skills

Version: 1.0

---

# Purpose

Skills define what an Object is capable of doing.

Instead of every Object having its own unique behavior, creators build games by attaching reusable Skills to Objects.

This encourages consistency, reduces repetitive work, and helps creators think in terms of abilities rather than programming.

---

# Overview

A Skill is a reusable behavior that can be attached to one or more Objects.

Skills describe capabilities such as movement, animation, interaction, or actions performed during gameplay.

An Object may have multiple Skills, and the same Skill may be shared by many different Objects.

---

# Design Goals

Skills should:

- Be easy to understand.
- Be reusable.
- Encourage experimentation.
- Reduce duplication.
- Work consistently across every Object.
- Grow naturally with the creator's knowledge.

---

# How Skills Work

A creator selects an Object and adds one or more Skills.

Each Skill gives that Object a new capability.

Examples include:

- Jump
- Move
- Rotate
- Follow
- Shoot
- Collect
- Bounce
- Patrol
- Animate

Multiple Skills can work together to create more complex gameplay.

---

# Reusable by Design

Skills are shared assets.

Editing a shared Skill updates every Object using it.

This allows creators to make broad changes quickly.

For example:

A "Jump" Skill attached to five different characters can be edited once, causing every character to use the updated version.

---

# Duplicating Skills

Sometimes creators want a Skill to behave differently on a specific Object.

In these situations, a Skill can be duplicated.

The duplicated Skill becomes independent of the original.

Future changes affect only the copied version.

This workflow encourages reuse while preserving creative flexibility.

---

# Skill Library

Every Project contains a Skill Library.

The Skill Library displays every Skill currently available in the Project.

Creators can:

- View Skills.
- Edit Skills.
- Duplicate Skills.
- Rename Skills.
- Attach Skills to Objects.
- Remove unused Skills.

The library acts as a central place for managing reusable behaviors.

---

# Skill Properties

Every Skill contains editable settings.

Examples include:

- Speed
- Direction
- Duration
- Cooldown
- Force
- Distance
- Delay

Different Skills expose different properties depending on their purpose.

---

# Skills and Brain

Skills define what an Object can do.

Brains decide when those Skills should be used.

Example:

A Character has:

- Jump Skill
- Move Skill

Its Brain decides:

"If the player presses Jump, use the Jump Skill."

Separating abilities from decision making keeps both systems simple.

---

# Skills and Information

Skills often use Information.

Examples include:

- Jump Height
- Move Speed
- Damage
- Attack Range

Changing Information allows creators to customize a Skill without changing its overall behavior.

---

# Official Skills

Version 1 includes a collection of official Skills.

These provide creators with useful starting points and demonstrate good design practices.

Official Skills should be well documented and easy to understand.

---

# Editing Workflow

A typical workflow is:

1. Select an Object.
2. Open its Skills.
3. Add a Skill.
4. Configure the Skill.
5. Test the result.
6. Adjust if necessary.

The workflow should remain simple regardless of the Skill being edited.

---

# User Experience

Creators should think:

"I want this character to jump."

rather than:

"I need to write jump code."

Skills translate creative intentions into reusable gameplay behaviors.

---

# Version 1 Scope

Version 1 includes:

- Skill Library.
- Shared Skills.
- Skill duplication.
- Skill editing.
- Skill assignment.
- Official Skills.

These systems provide the foundation for reusable gameplay behavior.

---

# Future Expansion

Future versions may introduce:

- Community Skill packs.
- Skill categories.
- Skill templates.
- Advanced Skill composition.
- Skill sharing between Projects.

These additions should build upon the same reusable philosophy established in Version 1.

---

# Related Documents

- Engine Overview.md
- Objects.md
- Brain.md
- Information.md

---

# Guiding Principle

Skills should make creating gameplay feel like combining building blocks rather than writing code.