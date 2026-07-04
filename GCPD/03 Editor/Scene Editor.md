# Scene Editor

Version: 1.0

---

# Purpose

The Scene Editor is the primary workspace where creators build their games.

It combines all engine systems into a single, focused editing experience that encourages experimentation, rapid iteration, and creativity.

The Scene Editor should feel approachable for beginners while remaining powerful enough to support increasingly complex projects.

---

# Overview

The Scene Editor allows creators to construct game Scenes by placing Objects, configuring their behavior, and testing ideas.

It is designed around the principle of a contextual interface, where the available tools adapt to the creator's current task.

The Scene Editor is the workspace creators will spend the most time using.

---

# Design Goals

The Scene Editor should:

- Be simple to understand.
- Minimize distractions.
- Encourage experimentation.
- Keep relevant tools easily accessible.
- Provide immediate visual feedback.
- Work consistently across all supported devices.

---

# Contextual Interface

The editor changes depending on what the creator is currently doing.

Examples include:

When decorating a Scene:

- Object Library
- Decorations
- Placement tools

When editing an Object:

- Object properties
- Skills
- Brain
- Information

When editing a World:

- Environment settings
- World properties

The interface should always prioritize the creator's current task.

---

# Workspace

The editor is divided into several functional areas.

These include:

- Scene View
- Toolbar
- Context Panel
- Bottom Actions
- Companion (when active)

The exact layout adapts to the device while preserving the same workflow.

---

# Scene View

The Scene View displays the current Scene.

Creators interact directly with Objects by:

- Selecting
- Dragging
- Moving
- Rotating
- Scaling

The Scene View should remain the primary focus of the editor.

---

# Object Library

The Object Library contains every available Object that can be placed into the current Scene.

Creators can:

- Browse Objects.
- Search Objects.
- Drag Objects into the Scene.
- Discover newly unlocked content.

Objects should be organized into clear categories.

---

# Selection

Selecting an Object makes it active.

The selected Object displays:

- Selection outline
- Handles
- Contextual editing options

Selection should always provide clear visual feedback.

---

# Object Manipulation

Creators can manipulate selected Objects using simple visual controls.

Version 1 includes:

- Move
- Rotate
- Scale
- Duplicate
- Delete

Changes should update immediately.

---

# Camera Controls

Creators can navigate the Scene using camera controls.

Version 1 includes:

- Pan
- Zoom

Camera movement should feel smooth and predictable.

---

# Context Panel

The Context Panel changes based on the current selection.

Examples include:

Object selected:

- Properties
- Skills
- Brain
- Information

World selected:

- Environment settings

Nothing selected:

- Scene settings

Only relevant options should be displayed.

---

# Scene Management

Creators can:

- Rename Scenes.
- Create new Scenes.
- Duplicate Scenes.
- Delete Scenes.
- Switch between Scenes.

Scene management should remain simple regardless of project size.

---

# Undo and Redo

Every meaningful editing action should support:

- Undo
- Redo

Creators should always feel safe experimenting.

Undo history should remain available until the project is closed.

---

# Autosave

Projects are automatically saved while editing.

Autosave should occur frequently without interrupting the creator.

If the application closes unexpectedly, the project should be recoverable.

---

# Playground Integration

The Scene Editor connects directly to the Playground.

Creators should be able to:

- Play the current Scene.
- Stop testing.
- Restart testing.

Testing should require as little friction as possible.

---

# Companion Integration

During the Creator Journey, the Companion guides creators through the Scene Editor.

Examples include:

- Highlighting tools.
- Explaining features.
- Pointing to buttons.
- Celebrating completed actions.

Outside guided learning, the Companion remains available but less intrusive.

---

# Cross-Platform Support

The Scene Editor adapts to different screen sizes while preserving the same workflow.

Desktop:

- Larger workspace.
- Persistent side panels where appropriate.

Tablet:

- Optimized touch controls.
- Flexible contextual panels.

Mobile:

- Full-screen editing.
- Slide-in panels.
- Touch-first interaction.

The creator should feel at home regardless of device.

---

# User Experience

The Scene Editor should feel welcoming rather than overwhelming.

Creators should always know:

- What they are editing.
- Which tools are available.
- What to do next.

The interface should stay out of the way of creativity.

---

# Version 1 Scope

Version 1 includes:

- Scene View.
- Object placement.
- Object editing.
- Camera controls.
- Contextual interface.
- Scene management.
- Undo.
- Redo.
- Autosave.
- Playground integration.

---

# Future Expansion

Future versions may introduce:

- Grid snapping.
- Guides.
- Multi-object editing.
- Advanced layering.
- Collaborative editing.
- Custom editor layouts.

These additions should enhance the editing experience while preserving simplicity.

---

# Related Documents

- Engine Overview.md
- Objects.md
- Playground.md
- Project Management.md
- User Interface.md

---

# Guiding Principle

The Scene Editor should make building games feel as natural as arranging toys on a play table, while providing the power needed to turn those ideas into complete interactive experiences.