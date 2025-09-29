<a id="readme-top"></a>

<!-- SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]

<!-- HEADER -->
<br />
<div align="center">
    <a href="https://github.com/BudzioT/Godot_Super-Wakatime">
        <img src="https://cloud-bo1ln2br1-hack-club-bot.vercel.app/0godotwaka22.png"  alt="Godot Wakatime"/>
    </a>
    <h3 align="center"> Godot Super Wakatime </h3>
    <p align="center">
        Tool to measure time spent in loved by many people game engine - Godot
        <br />
        Officially approved to use in High Seas event created by Hack Club
        <br />
        <br />
        <a href="https://godotengine.org/asset-library/asset/3484">Get from Asset Lib</a>
        ·
        <a href="https://youtu.be/rqAc-YdVXyM">View Demo</a>
        ·
        <a href="https://github.com/BudzioT/Godot_Super-Wakatime/issues/new">Report Bug / Request Feature</a>
    </p>
</div>

<!-- CONTENTS -->
<details>
    <summary>Table of Contents</summary>
    <ol>
        <li>
            <a href="#about">About The Project</a>
            <ul>
                <li><a href="#built-with">Built Using</a></li>
            </ul>
        </li>
        <li>
            <a href="#getting-started">Getting Started</a>
            <ul>
                <li><a href="#installation">Installation</a></li>
            </ul>
        </li>
        <li><a href="#usage">Usage</a></li>
        <li><a href="#license">License</a></li>
    </ol>
</details>


<!-- ABOUT -->


## Aura Arena - Game Overview

Aura Arena is a top-down 2D zombie survival game built with the Godot Engine. The player must survive as long as possible against waves of zombies and powerful bosses in a dynamic arena.

### Gameplay
- **Player Movement:** Control the player using WASD or arrow keys. The player can move in all directions and has smooth running/idle animations.
- **Combat:** The player automatically fires bullets that target the nearest enemy. Bullets deal damage and disappear on impact.
- **Enemies:**
    - **Zombie Green:** Regular zombies that chase the player and deal damage on contact.
    - **Zombie Queen:** Boss enemy with higher health and damage, spawns at intervals.
- **Health System:**
    - The player starts with 100 health. Taking damage from enemies reduces health. If health reaches zero, the player dies and the game ends.
    - Health boxes spawn periodically and restore health when picked up.
- **Power-ups:**
    - **Aura:** Damages enemies that enter its area.
    - **Health Box:** Restores player health when collected.
- **Arena:**
    - Tile-based map with obstacles and open areas for movement and combat.
    - Enemies spawn around the player at random angles and distances.
- **Timers:**
    - Multiple timers control enemy spawning, bullet firing, boss appearance, and health box drops.
- **Main Menu:**
    - Start, Options, and Exit buttons with custom fonts and backgrounds.

### Controls
- **Move Up:** W or Up Arrow
- **Move Down:** S or Down Arrow
- **Move Left:** A or Left Arrow
- **Move Right:** D or Right Arrow

### Features
- Fast-paced zombie survival gameplay
- Multiple enemy types and boss fights
- Automatic bullet targeting and firing
- Health and damage system with pickups
- Power-ups (Aura, Health Box)
- Progress bar and stopwatch for survival time
- Main menu with options
- Built with Godot and GDScript

### Technical Details
- **Scenes:**
    - `game.tscn`: Main gameplay scene
    - `main_menu.tscn`: Main menu interface
    - `enemy_spawner.tscn`: Handles enemy spawning logic
    - `health_box.tscn`: Health pickup item
    - `damage_zone.tscn`: Areas that deal damage to the player
    - `aura.tscn`: Power-up area that damages enemies
- **Scripts:**
    - `game_manager.gd`: Manages game state, timers, spawning, and UI
    - `player.gd`: Handles player movement, health, and animations
    - `zombie_green.gd`: Regular zombie enemy logic
    - `zombie_queen.gd`: Boss enemy logic
    - `bullet.gd`: Bullet targeting and damage
    - `health_box.gd`: Health pickup logic
    - `damage_zone.gd`: Damage area logic
    - `aura.gd`: Aura power-up logic

### Assets
- Pixel art sprites for player, zombies, and bosses
- Custom tilemaps and backgrounds
- Sound effects for enemy death and pickups
- Fonts and UI elements for menus and HUD

### Getting Started
1. Open the project in Godot.
2. Run the main scene (`game.tscn`).
3. Use the controls to move, avoid zombies, collect health boxes, and survive as long as possible.
4. Track your survival time and try to beat your best score!

---


### Built Using
I used the Ouch! CLI tool for decompression of files <br />
This project was built using one simple, yet powerful language.<br />
It required a lot of workarounds, but it was a pleasure to use it
* [![GDScript][Godot]][Godot-url]
* [![Ouch!][Ouch-shield]][Ouch-url]

<p align="right">(<a href="#readme-top">top</a>)</p>

<!-- GETTING STARTED -->
## Getting Started
How to install and use this software? It's easy!

### Installation
You can either download it from the [Godot Asset Library](https://godotengine.org/asset-library/asset/3484).
<br />Or you can manually install it, here's how to do it!
1. Clone the repository
    ```sh
    git clone https://github.com/BudzioT/Godot_Super-Wakatime.git
    ```
2. Go into your project
3. Insert the entire `./addons` folder into your project `res://` directory

<p align="right">(<a href="#readme-top">top</a>)</p>

<!-- USAGE -->
## Usage
Don't know how to use this plugin? Here are the steps:
1. Turn on the plugin in your plugins. In your `Project -> Project Settings -> Plugins -> `Click the `Enable` checkbox near this plugin
2. If prompted for API key, provide it from Wakatime website
3. if there is an issue with it, please manually create `~/.wakatime.cfg` file with these contents:
    ```sh
    [settings]
    api_key=xxxx
    ```
    Where xxxx is your api key
<br /><br />
If you are coming from High Seas used this:
    ```sh
    [settings]
    api_url = https://waka.hackclub.com/api
    api_key=xxxx
    ```
4. Wakatime CLI should have been installed automatically along with Ouch! Decompression library
5. Work on your project! You should see your results on either Wakatime or Hackatime!
6. You can also see your time at the bottom panel

<p align="right">(<a href="#readme-top">top</a>)</p>

<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE` for more information.

<p align="right">(<a href="#readme-top">back to top</a>)</p>


<!-- URLS -->
[contributors-shield]: https://img.shields.io/github/contributors/budziot/Godot_Super-Wakatime?style=for-the-badge
[contributors-url]: https://github.com/BudzioT/Godot_Super-Wakatime/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/budziot/Godot_Super-Wakatime?style=for-the-badge
[forks-url]: https://github.com/BudzioT/Godot_Super-Wakatime/forks
[stars-shield]: https://img.shields.io/github/stars/budziot/Godot_Super-Wakatime?style=for-the-badge
[stars-url]: https://github.com/BudzioT/Godot_Super-Wakatime/stargazers
[issues-shield]: https://img.shields.io/github/issues/budziot/Godot_Super-Wakatime?style=for-the-badge
[issues-url]: https://github.com/BudzioT/Godot_Super-Wakatime/issues
[license-shield]: https://img.shields.io/github/license/budziot/Godot_Super-Wakatime?style=for-the-badge
[license-url]: https://github.com/BudzioT/Godot_Super-Wakatime/blob/master/addons/godot_super-wakatime/LICENSE
[product-screenshot]: https://cloud-j4wibbzz7-hack-club-bot.vercel.app/0image.png
[product-logo]: https://cloud-j4wibbzz7-hack-club-bot.vercel.app/2godotwaka2.png
[Godot]: https://img.shields.io/badge/Godot%20Engine-478CBF?logo=godotengine&logoColor=fff&style=flat
[Godot-url]: https://godotengine.org/
[Ouch-shield]: https://img.shields.io/badge/Ouch!-tool-blue?label=Ouch!
[Ouch-url]: https://github.com/ouch-org/ouch
[time-screenshot]: https://cloud-l88kldf50-hack-club-bot.vercel.app/0image.png
