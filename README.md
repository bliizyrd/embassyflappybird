# FlappyFish
A Cute fish flapping its way towards...infinity...how amusing!


## Where to play
[Play it here](https://bliizyrd.itch.io/flappyfish)

<img width="1145" height="645" alt="image" src="https://github.com/user-attachments/assets/fb88d2f3-57cf-48f4-ab66-b5932ca602e1" />

## Description
This is a game inspired by and made similar to Flappy Bird game that we all know.
however, instead of a bird, we have an adorable fish with SFX whenever it jumps, and music to go along with the flow.
This game is made inside Godot Engine and consists of a main menu and the actual game which has the player, background, sky and ceiling, all moving in parallax and pipes which the player has to avoid to not face inevitable doom(or start from 0).
there's also a score count and a high score count that updates whenever you beat your high score.

## How to play
Jump / Flap: Space
Restart: Space, after dying.

Goal: The goal is to be your high score by flying through the gap between the pipes. clearing each gap awards you 1 point and touching anything on the screen, like the ceiling, floor, or the pipes will result in a loss.

## Achievements
Main achievement is the endless and randomly generating pipes. pipes that the player has cleared will eventually disappear so the game does not start lagging.
this feature was made possible by creating a separate scene for the pipes and then instantiating them, the pipe position is chosen from a random range of gap y minimum and gap x maximum.
after the player goes through the pipes(which has a score zone in-between), the player is awarded one point that adds up with the current score.
another cool feature is the high score label. made possible through adding a SAVE_PATH const and FileAccess open and read then update. the high score then saves within each browser.
last feature and a small achievement is the fish's tilt when it flaps its wings or falls down, made possible through a clampf.

## Made with
Godot Engine 4.8 - For Building and Resources
GDScript - For Scripting
LibreSprite - For creation of Sprites and Textures
Sounds - Music taken from epidemic sound and SFX made by me in Jsfxr

## Run it locally
1. Download the zip file from this repository
2. Extract the zip file
3. Open godot
4. Click import in the project manager
5. Locate and select the 'project.godot' file.
6. Open the imported project
7. Press F5 to launch the game

## AI DISCLOSURE
NO AI WAS USED IN THE MAKING OF THIS GAME
