# Information

Version: 1.0

---

# Purpose

Information represents the data used by Objects, Skills, and Brains during gameplay.

It allows creators to customize and control how their games behave without needing to understand traditional programming concepts.

The platform intentionally uses the term **Information** instead of **Variables** because it is more approachable for beginners.

---

# Overview

Information stores values that can be created, changed, and read while a game is running.

Examples include:

- Health
- Coins
- Score
- Speed
- Lives
- Jump Height
- Player Name
- Timer

Information gives creators a simple way to make their games dynamic and interactive.

---

# Design Goals

Information should:

- Be easy to understand.
- Feel approachable.
- Be useful across the entire engine.
- Work consistently with Skills and Brains.
- Scale from simple games to more advanced projects.

---

# Types of Information

Version 1 supports several basic types of Information.

Examples include:

- Number
- Text
- True / False
- Timer

These types provide enough flexibility for a wide variety of beginner-friendly games.

---

# Scope of Information

Information can exist in different places.

## Object Information

Belongs to a single Object.

Example:

An enemy has:

- Health
- Speed
- Damage

Changing one enemy's Health does not affect other enemies.

---

## Shared Information

Shared across a Scene or Project.

Examples include:

- Score
- Coins Collected
- Remaining Lives
- Current Level

Any Object can read or modify shared Information when appropriate.

---

# Creating Information

Creators can create new Information whenever needed.

Examples:

- Magic Power
- Stars Collected
- Remaining Time
- Door Open

Meaningful names should be encouraged to make projects easier to understand.

---

# Editing Information

Information values can be changed by:

- Brains
- Skills
- Events
- Creator input

Examples include:

- Increase Score.
- Set Health to 100.
- Reduce Timer.
- Toggle Door Open.

Changes should immediately affect gameplay.

---

# Reading Information

Brains can check Information when making decisions.

Examples include:

- If Health is greater than zero.
- If Coins equal ten.
- If Door Open is true.
- If Timer reaches zero.

Reading Information allows creators to build responsive gameplay.

---

# Information and Skills

Skills may use Information to customize their behavior.

Examples include:

A Jump Skill uses:

- Jump Height

A Movement Skill uses:

- Speed

An Attack Skill uses:

- Damage

Changing Information changes the behavior without requiring modifications to the Skill itself.

---

# Information and Brain

Brains use Information to make decisions.

Examples include:

- Chase the player only if Alert is true.
- Open the gate when Keys Collected equals three.
- End the game when Lives reach zero.

Information acts as the communication layer between gameplay systems.

---

# User Interface

The Information editor should present values in a simple and organized way.

Creators should be able to:

- View Information.
- Create Information.
- Rename Information.
- Edit values.
- Delete unused Information.

The interface should prioritize clarity over technical detail.

---

# Naming

Creators should be encouraged to use descriptive names.

Good examples:

- Player Health
- Coins
- Speed
- Remaining Time

Poor examples:

- X
- Temp
- Data1

Clear naming makes projects easier to understand and maintain.

---

# User Experience

Creators should think:

"I want the player to have three lives."

instead of:

"I need to create an integer variable."

The platform should hide unnecessary programming terminology while teaching the same underlying concepts.

---

# Version 1 Scope

Version 1 includes:

- Number Information.
- Text Information.
- True / False Information.
- Timer Information.
- Object Information.
- Shared Information.
- Information editing.
- Information integration with Skills and Brains.

---

# Future Expansion

Future versions may introduce:

- Lists.
- Dictionaries.
- Custom data types.
- Visual data debugging.
- Information templates.
- Community Information libraries.

These additions should remain approachable and consistent with the platform's beginner-friendly philosophy.

---

# Developer Note

Throughout the creator-facing interface and documentation, this system is referred to as **Information**.

Within the engine implementation, developers may use the standard programming term **Variables** where appropriate.

This distinction preserves an approachable learning experience while maintaining familiar engineering terminology.

---

# Related Documents

- Engine Overview.md
- Objects.md
- Skills.md
- Brain.md

---

# Guiding Principle

Information should help creators think about what their game knows rather than how data is stored.
Information should help creators think about what their game knows rather than how data is stored.