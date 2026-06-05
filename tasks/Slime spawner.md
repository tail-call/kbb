# Slime Spawner Specification

## Overview
Implement an automated spawning system where a `Spawner` entity periodically generates `Slime` entities. The goal is to maintain a steady population of slimes in the game world.

## Requirements

### 1. Spawner Logic (`Spawner.lua`)
- **Periodic Spawning**: The spawner must trigger a spawning event every 10 seconds.
- **Population Cap**: The spawner should maintain a population of up to 5 active slimes.
- **Dynamic Spawning**: 
    - If the current number of active slimes spawned by this specific spawner is less than 5, a new slime should be spawned.
    - If the number of active slimes is already 5, the spawner should remain idle.
- **Death Detection**: The spawner must be able to detect when a previously spawned slime has been killed by subscribing to the `die` event or checking for its removal from the game entities.
- **Implementation Detail**: The `update(self, dt)` method should handle the timer and the spawning/tracking logic.

### 2. Command Implementation (`Commands.lua`)
- **New Command**: Add a new command (e.g., `spawn_spawner`) to the command environment.
- **Functionality**: When executed, this command should use `spawnEntityAtCursor` to place a new `Spawner` instance at the user's cursor position.

### 3. Rendering (`Draw.lua`)
- **Spawner Representation**: Implement the drawing logic for the `Spawner` entity.
- **Style**: Use abstract vector graphics (e.g., `withColor`, `withTransform`) as established in the codebase.

### 3. Dependencies
- Uses `Guy.makeSlime(pos)` from `Guy.lua` for entity creation.
- Uses `tileset.quads.slime` from `cal/Tileset.lua` for visual representation.

## Todo List
- [x] **Modify `Spawner.lua`**
    - [x] Update `slots` to include tracking for active slimes (e.g., an array of spawned `Guy` objects).
    - [x] Implement `update(self, dt)` logic for the 10-second timer.
    - [x] Implement the logic to spawn `Guy.makeSlime(self.pos)` when the count is $< 5$.
    - [x] Implement the logic to prune dead slimes from the tracking list or use `ruleBook` to detect removal.
- [x] **Modify `Game.lua`**
    - [x] Notify slime spawner about deaths
- [x] **Modify `Commands.lua`**
    - [x] Add the `spawn_spawner` command to the `env` table.
    - [x] Implement the command using `spawnEntityAtCursor` with a factory function that returns a new `Spawner`.
- [ ] **Modify `Draw.lua`**
    - [ ] Implement the drawing logic for the `Spawner` entity using vector graphics.
