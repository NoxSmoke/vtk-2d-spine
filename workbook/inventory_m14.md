# M14 Inventory – GDQuest Side-Scroller

This file is a high-level map of the GDQuest module 14 project.  
Keep entries short and blunt; details live in per-file audits.

---

## Scenes

| Path                               | Type        | Role in Game Loop                         | Notes                         | Decision (keep / refactor / replace) |
|------------------------------------|------------|--------------------------------------------|-------------------------------|--------------------------------------|
| res://main.tscn                    | Main       | Entry point, sets world + UI               |                               |                                      |
| res://scenes/player.tscn           | Player     | Player avatar, movement, combat/etc        |                               |                                      |
| res://scenes/camera.tscn           | Camera     | Follows player, bounds, shake, transitions |                               |                                      |
| res://levels/level_01.tscn         | Level      | First playable level                       |                               |                                      |
| …                                  | …          | …                                          |                               |                                      |

Fill this table straight from the Godot FileSystem / scene list.

---

## Scripts

| Path                                   | Attached To             | Responsibility                             | Notes                       | Decision |
|----------------------------------------|-------------------------|--------------------------------------------|-----------------------------|----------|
| res://scripts/player.gd                | player.tscn             | Input → movement → state / animation       |                             |          |
| res://scripts/camera_controller.gd     | camera.tscn             | Follow, look-ahead, shake, transitions     |                             |          |
| res://scripts/moving_platform.gd       | moving_platform.tscn    | Platform motion (path, speed, easing)      |                             |          |
| res://scripts/door.gd                  | door.tscn               | Opens/closes; reacts to triggers/plates    |                             |          |
| res://scripts/pressure_plate.gd        | pressure_plate.tscn     | Detects bodies, signals door/logic         |                             |          |
| …                                      | …                       | …                                          |                             |          |

---

## TileSets / TileMaps

| Path                                  | Type     | Usage                              | Custom Data (yes/no) | Notes                       |
|---------------------------------------|----------|------------------------------------|----------------------|-----------------------------|
| res://tiles/world_tileset.tres        | TileSet  | Ground, walls, platforms           |                      |                             |
| res://tiles/props_tileset.tres        | TileSet  | Decorations / background props     |                      |                             |
| res://levels/level_01_tilemap.tscn    | TileMap  | Layout for first level             |                      |                             |
| …                                     | …        | …                                  |                      |                             |
