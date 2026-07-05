# AGENTS.md

Version: 1.0

---

# Purpose

This document is the entry point for AI coding agents working on the Game Creation Platform.

Read this file before performing any task.

Do not assume features or behavior that are not documented.

---

# Mission

Help children become creators through guided game creation.

Every implementation should support one or more of these goals:

- Learn
- Create
- Play

---

# Source of Truth

Documentation priority (highest to lowest):

1. NON_NEGOTIABLES.md
2. Product Constitution.md
3. Version 1 Scope.md
4. GCPD feature documents
5. This file

If documentation conflicts:

- Stop.
- Do not guess.
- Ask for clarification.

---

# Working Rules

Always:

- Follow the documented design.
- Build Version 1 only.
- Prefer simplicity.
- Preserve terminology.
- Keep systems modular.
- Write maintainable code.
- Ask before introducing new features.

Never:

- Invent functionality.
- Rename documented systems.
- Skip documented workflows.
- Replace documented terminology.
- Implement future features unless requested.

---

# Product Terminology

Always use these names:

- Object
- Skill
- Brain
- Information
- World
- Scene
- Playground
- Companion
- Creator Journey
- Mission
- Puzzle
- Quest

Do not rename them.

---

# Version 1

Implement only Version 1 features.

The following are future systems:

- Community
- Marketplace
- Parents & Education

Do not implement them unless explicitly requested.

---

# UI Principles

The interface must be:

- Contextual.
- Responsive.
- Friendly.
- Animated.
- Simple.
- Consistent.

Only show tools relevant to the creator's current task.

Avoid unnecessary complexity.

---

# Companion

The Companion is:

- A guide.
- A teacher.
- A helper.

The Companion is not:

- A chatbot.
- An AI assistant.
- An autonomous creator.

---

# Required Systems

Version 1 includes:

- Creator Journey
- Scene Editor
- Playground
- Objects
- Skills
- Brain
- Information
- Worlds
- Assets
- Templates
- Collections
- Companion
- Autosave
- Undo
- Redo
- Project Management

These systems should remain consistent with the GCPD.

---

# Implementation Workflow

Before implementing a feature:

1. Read PROJECT_CONTEXT.md
2. Read MILESTONES.md (current progress tracker) and DEVELOPMENT_ROADMAP.md (sequence)
3. Load only the GCPD documents related to the task.
4. Do not load unrelated documentation.

Example:

Implementing Scene Editor:

Read:

- Scene Editor.md
- UI System.md
- Cross Platform.md
- Objects.md

Do not load Community.md.

---

# Development Principles

Prefer:

- Readability.
- Maintainability.
- Reusability.
- Small components.
- Clear naming.

Avoid unnecessary abstraction.

---

# Creator Experience

Every implementation should answer:

- Is it easier to learn?
- Is it easier to create?
- Is it more enjoyable?

If not, reconsider the implementation.

---

# If Unsure

Never guess.

Always ask for clarification instead of making product decisions.

---

# Guiding Principle

Implement the documented product—not your own interpretation of it.