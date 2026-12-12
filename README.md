# Little Jump

**Aim. Jump. Grab every coin. Reach the glow.**

A small, minimalist arc-jumping puzzle. You are a little white cube in a snowy night sky.
Platforms float, gaps are wide, and every jump is a single perfect arc you have to line up first.

![Start Screen](/screenshots/title.png)
(/screenshots/screenshots/screenshot1.png)
(/screenshots/screenshots/screenshot2.png)

**Play it:** [https://mysticbot32.itch.io/little-jump]

## How to play

- Stand on a platform and **aim your jump**. A dotted arc shows exactly where you will land.
- **Collect every coin.** The goal stays dim and asleep until the counter hits zero.
- **Reach the goal.** It pulls you in, spins you around, and takes you to the next level.
- **Fall off the world?** The level restarts, and the coins come back.

## Controls

| Key | Action |
| --- | --- |
| Left / Right arrow | Aim sideways (distance of the jump) |
| Up / Down arrow | Aim up and down (height of the jump) |
| Space | Jump |

You can only jump while standing on a platform.

## Features

- A dotted arc preview that uses the same physics as the real jump, so what you see is what you get
- Coins that act as keys for the goal
- Handcrafted levels, built from simple text maps
- A goal that pulls the cube in with a smooth glide, a spin and a particle burst
- Falling snow, drifting clouds and mountain silhouettes behind every level

## Run it from source

1. Install [Godot 4.7](https://godotengine.org/) (any Godot 4 version close to it should work).
2. Clone this repo and open `project.godot` in Godot.
3. Press **F5**. The project's main scene is the start screen.

## How levels work

Each level is a text map stored in the `LEVELS` list in `game.gd` (an autoload called `Game`).
`test_level.gd` reads the map and builds the level from it. The first row is the top of the level.

| Symbol | Meaning |
| --- | --- |
| `.` | Empty space |
| `=` | Thin ledge |
| `#` | Solid block |
| `@` | Player start |
| `o` | Coin |
| `G` | Goal |

One block is 92 pixels. To add a level, add another map string to `LEVELS`.

## Project layout

- `start_screen.tscn`: title screen, the main scene
- `level.tscn` + `test_level.gd`: the level builder, coin counter and win/fall handling
- `player.tscn` + `scripts/player.gd`: the cube, aiming, arc preview and jump
- `goal.tscn`: the goal, its pull zone and the finish sequence
- `coin.tscn`: a collectible coin
- `decor.tscn` + `decor.gd`: sky, mountains, clouds and snow
- `game.gd`: autoload with the level list and the current level index
- `fonts/`: Space Grotesk (SIL Open Font License, see the license file in its folder)

## Credits

- Made by Gregory with Godot 4
- Font: Space Grotesk, licensed under the SIL Open Font License.

