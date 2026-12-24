This repository was created by Oriana Keserue for the 20 game challenges.

# Description
This project aimed to recreate the legendary Pong game from the 1970s as part of the first challenge from the 20 games challenge.
Godot, an open-source game engine, was used to create the mechanics of the game. The assets were created by me using Aseprite.

Godot works with scenes (.tcsn objects) and scripts (.gd) that can be attached to scenes.
## Main scene
The game scene and related script regroups all the sub-scenes that make the game and orchestrate the start, end, and pause.

The implementation was made from a simple Node2D.

## Paddles
### 2-Players
Paddles are moveable by players using w- and s-keys for the left one, and up-arrow and down-arrow for the right one.

The implementation was made from a CharacterBody2D node, as they provide with basic player-controlled physics. A CollisionShape2D node was added, with a rectangle shape to match the paddles assets.

### AI paddle
Players can choose to play against an AI paddle from the menu. The right-hand paddle will be taken by the AI in this mode. 
This paddle was coded to follow the ball but with a latency of a few milliseconds (randomly generated) to mimic human reaction-time. 

It was implemented with the same nodes as described in 2.1.

## Ball
At the start, the ball waits for 1.5sec before launching in a random direction (left or right, and with random angle). It has a starting speed that keeps on incrementing each time it collides with a paddle, making the game increasingly difficult.

The ball was implemented with a CharacterBody2D node, as it provides basic physics process. I added some more physics process by making the ball bounce almost perpendicularly (some randomness were added) as it touched a paddle. A CollisionShape2D node was added, with a circle shape to match the ball asset.
The ball emits signals each time it touches the field boundaries so that the ui script can keep count of the scores and reposition the ball at the center for the next round.

## UI
The UI scenes and scripts manage the menu, pause, and scoring system. When launching the game and anytime the pause button is pressed, players can choose to play with another player (2-player mode) or against an AI (1-player mode). In changing the mode, the scores go back to zero and the first round starts.

It was implemented using a CanvasLayer main node, and various labels and buttons sub-nodes.

# Instructions
You can find the latest working version of the game in itch.io: 

https://razovius.itch.io/pong

# Resources
- 20 games challenge: https://20_games_challenge.gitlab.io/challenge/
- The Godot Engine: https://godotengine.org/

# Credits
SFX credits to Ovani Sound (https://store.godotengine.org/asset/ovani-sound/sound-fx-starter-pack-vol/)

# Disclaimer
No generative AI was used in this project.
