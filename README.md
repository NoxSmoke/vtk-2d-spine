# VTK 2D Spine – GDQuest M14 Breakdown

## Purpose

This repo is a **lab notebook + spine template** built from the GDQuest side-scrolling project (Module 14).

Goals:

- Reverse-engineer the GDQuest M14 platformer.
- Extract reusable architecture for a 2D platformer “spine”:
  - Player, camera, movers, puzzles, FX, audio, autoloads.
- Decide, for every piece:
  - **Keep as-is**
  - **Refactor**
  - **Replace with a spine module**
- Enforce time-based motion and mobile-friendly performance budgets.

This is **not** the game itself; it’s the reference backbone.

## Structure

- `docs/`  
  Architecture notes, checklists, motion & FX policy.
- `workbook/`  
  Inventory, file audits, and ADRs (Architecture Decision Records) for M14.
- `src/`  
  Spine code skeletons (Godot 4.x) for:
  - `autoload/` – global singletons (e.g. QualityTier, Sfx).
  - `camera/` – camera controller.
  - `platform/` – moving platforms and movers.
  - `puzzle/` – doors, pressure plates, triggers.
  - `fx/` – VFX orchestration.
  - `common/` – shared notes/utilities (e.g. atlas UV rules).

## Workflow

1. Use `workbook/inventory_m14.md` to list **every** important scene, script, and tileset from the GDQuest project.
2. For high-impact files (player, camera, movers, doors/plates), copy `workbook/audit_template.md` into a new file and fill it out.
3. When you make a design choice (e.g. “All movers are time-based tweens”), log it as an ADR using `workbook/adr_template.md`.
4. Implement reusable versions of these systems under `src/` for future projects.
