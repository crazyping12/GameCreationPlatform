# Project Context

Version: 1.0

---

# Purpose

This document provides high-level context for AI development assistants and future contributors working on the Game Creation Platform.

Before implementing any system, this document should be read together with the Game Creation Platform Design (GCPD).

Its purpose is to communicate the product's philosophy, priorities, and expectations before technical implementation begins.

This document is not a technical specification.

It exists to ensure every engineering decision supports the intended product experience.

---

# Project Summary

The Game Creation Platform is an educational game creation platform designed primarily for children.

Unlike traditional game engines, the platform teaches game development progressively through guided learning, creative exploration, and immediate experimentation.

The platform is designed around one core belief:

> Every child can become a creator.

Everything implemented should reinforce this belief.

---

# Primary Goal

The objective is **not** to build the most powerful game engine.

The objective is to build the most approachable game creation experience possible.

Power should emerge gradually through learning rather than overwhelming creators from the beginning.

---

# Target Audience

Primary audience:

- Children approximately 8–14 years old.

Secondary audience:

- Parents.
- Educators.
- Beginners interested in learning game creation.

The platform should never assume technical knowledge.

---

# Core Product Goals

Every system should support one or more of the following goals:

- Learn
- Create
- Play

If a feature does not contribute to these goals, it should be questioned before implementation.

---

# Product Philosophy

The platform teaches by doing.

Creators should spend the majority of their time experimenting, building, and testing rather than reading instructions.

The software should reduce fear of failure and encourage curiosity.

Every interaction should make creators feel increasingly confident.

---

# Creator Journey First

The Creator Journey is the heart of Version 1.

Every major system exists to support it.

If implementation priorities conflict, the Creator Journey takes precedence.

---

# Progressive Learning

Creators should never receive all tools immediately.

New concepts are introduced through guided learning.

Creative freedom expands naturally alongside knowledge.

Complexity is introduced gradually.

---

# The Companion

The Companion is a guide.

Its purpose is to welcome, teach, encourage, and celebrate.

It should never become intrusive or distracting.

As creators gain experience, the Companion gradually becomes less active.

---

# Simplicity

The platform intentionally favors simplicity over feature count.

Avoid implementing advanced workflows unless they clearly improve the experience for beginners.

Whenever multiple solutions exist, prefer the one that is easier to understand.

---

# User Interface

The interface follows the creator's attention.

Only tools relevant to the current task should receive focus.

Avoid clutter.

Avoid unnecessary windows.

Avoid exposing advanced controls before they are needed.

---

# Editing Philosophy

Creators should feel safe experimenting.

The editor should support:

- Undo
- Redo
- Autosave
- Easy testing
- Easy recovery

Mistakes should never feel permanent.

---

# Version 1 Priorities

Version 1 focuses exclusively on delivering one complete creative journey.

Creators should be able to:

- Learn.
- Build.
- Test.
- Improve.
- Complete their own game.

Systems that do not directly support this journey may be postponed.

---

# Future Systems

The following systems are intentionally planned for future versions:

- Community
- Publishing
- Marketplace
- Cloud Synchronization
- Parent Dashboard
- Classroom Tools

Do not introduce dependencies on these systems during Version 1 implementation.

---

# AI Development Guidelines

When making implementation decisions:

- Prioritize simplicity.
- Favor readability over cleverness.
- Prefer reusable systems.
- Avoid premature optimization.
- Design for future expansion without increasing present complexity.
- Respect the Product Constitution.

When uncertain, choose the solution that provides the clearest experience for beginner creators.

---

# Source of Truth

When conflicts occur between documents, follow this priority order:

1. Product Constitution
2. Vision
3. Version 1 Scope
4. Individual System Documents

Implementation decisions should never contradict higher-level product principles.

---

# Final Reminder

The goal is not simply to build software.

The goal is to build confidence.

Every feature should help creators believe:

> "I can make games."
> "I can make games."