<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         LANGUAGE                                          | -->
<!-- |-------------------------------------------------------------------------------------------| -->
<div align="right">
  <a href="README.md">
    <img src="https://img.shields.io/badge/🇫🇷 Français-555555?style=for-the-badge" alt="Français"/>
  </a>
  <a href="README.en.md">
    <img src="https://img.shields.io/badge/🇬🇧 English-1e3a5f?style=for-the-badge" alt="English"/>
  </a>
</div>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          HEADER                                           | -->
<!-- |-------------------------------------------------------------------------------------------| -->
<h1 align="left">🎓 CramptoGame</h1>

<p align="justify">
CramptoGame is a pixel art management game where you play a student during one school year. Week after week, the player makes choices that change their grades, their morale and their wallet, with one goal: get through the year without breaking down. The project is made for the T3 project of the BUT Informatique (computer science degree) at the IUT Robert Schuman, based on the PET-H subject (reference repository: <a href="https://git.unistra.fr/erdal-salmane-boudraa-roche/sonic-team">sonic-team</a>).
</p>

> **This project is still in development and is not finished.** Some parts of the game, like the shop, do not have their final style yet. The game itself is in French.

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         ABOUT                                             | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🧠 About the project

<p align="justify">
Mental health depends on many factors. Even if stress and anxiety are common problems, the environment and social determinants have a strong influence on mental health and on the risk of mental disorders. These determinants include income, living situation, sex or gender, and migration status. The game shows these differences through four characters in different situations.
</p>

How a game goes:

- **Character choice**: four students, each with their own story, starting stats and income.
- **The week**: events happen during the week, and the player chooses how to react. Each choice changes their stats and money, and some of them need an item.
- **The weekend**: the player manages their time in their bedroom (study, rest, go out) and can buy items in the shop.
- **The results**: at any time, the player checks their results and adjusts their choices to keep their gauges balanced.

<br>

The stats of the game:

- **School**: science, literature, methodology and attendance. You need at least 50 to pass the year.
- **Morale**: social life, leisure and sleep.
- **Wallet**: the money available and what comes in or goes out every month (job, help from parents, grant…).

<br>

Two game modes:

- **Finite mode**: get through the year, from September to June.
- **Infinite mode**: play year after year, with a minimum to reach that goes up every year.

<br>
<p align="justify">
The game is made with the Godot engine, in GDScript. The animated backgrounds change with the seasons of the school year, and the color of the highlighter in the menus can be chosen in the settings.
</p>

| Technology | Use |
|:---:|---|
| ![Godot](https://img.shields.io/badge/Godot_4-478CBF?logo=godotengine&logoColor=white&style=for-the-badge) | Game engine |
| ![GDScript](https://img.shields.io/badge/GDScript-355570?logo=godotengine&logoColor=white&style=for-the-badge) | Game logic and interfaces |
| ![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white&style=for-the-badge) | Scripts that make some of the images |
| ![PlantUML](https://img.shields.io/badge/PlantUML-6DB33F?style=for-the-badge) | UML diagram of the project |

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        PREVIEW                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📸 Preview

**Main menu:**
<div align="center">
  <img src="docs/readme/main_menu.png" alt="Main menu" width="700"/>
</div>
<br>

**Mode choice:**
<div align="center">
  <img src="docs/readme/mode_select.png" alt="Mode choice" width="700"/>
</div>
<br>

**Character choice:**
<div align="center">
  <img src="docs/readme/character_select.png" alt="Character choice" width="700"/>
</div>
<br>

**An event of the week:**
<div align="center">
  <img src="docs/readme/event.png" alt="Event of the week" width="700"/>
</div>
<br>

**The details of a choice and its effects on the stats:**
<div align="center">
  <img src="docs/readme/event_choice.png" alt="Details of a choice" width="700"/>
</div>
<br>

**The bedroom during the weekend:**
<div align="center">
  <img src="docs/readme/weekend.png" alt="Weekend" width="700"/>
</div>
<br>

**The settings:**
<div align="center">
  <img src="docs/readme/settings.png" alt="Settings" width="700"/>
</div>
<br>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          USAGE                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🚀 Run the project

<p align="justify">
You need <a href="https://godotengine.org/download">Godot 4</a> (standard version, not the .NET one). In the Godot project manager, click <b>Import</b> and choose the <code>game/project.godot</code> file, then run the game with <b>F5</b>. The game starts on the main menu.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    PROJECT STRUCTURE                                      | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📁 Project structure

```text
cramptogame/
├── docs/
│   ├── readme/                  # Images used in the README
│   ├── naming_rules.md          # Naming rules of the code
│   └── uml.puml                 # UML diagram
├── game/                        # Godot project
│   ├── assets/
│   │   ├── background/          # Animated backgrounds (menus, seasons, weekend bedroom)
│   │   ├── character/           # Characters
│   │   ├── event/               # Images of the choices
│   │   ├── font/                # Font
│   │   ├── item/                # Item icons
│   │   ├── sounds/              # Sound effects
│   │   └── ui/                  # Paper pieces, highlighters by color, icons and theme
│   ├── core/autoload/           # Global scripts (GameManager, AudioManager, Highlighter)
│   ├── data/                    # Game resources (characters, events, items)
│   ├── models/                  # Data classes (Event, Choice, Item, StatModifier, StatType)
│   ├── ui/                      # One folder per screen, ui/common/ for shared elements
│   └── project.godot            # Godot project file
├── LICENSE                      # License of the game
├── README.md                    # Project documentation in French
└── README.en.md                 # Project documentation in English
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          TO DO                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🛠️ To do

<p align="justify">
The game is still in development. Here are the main things left to do:
</p>

```
- Finish the full game loop, from the first week to the end of the year.
- Give the shop the same style as the rest of the game.
- Add images for the choices of the events, they still show a question mark.

- Finish the infinite mode.
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                   LICENSE AND CREDITS                                     | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📜 License and credits

<p align="justify">
CramptoGame is distributed under the <b>PolyForm Noncommercial 1.0.0</b> license: noncommercial use only. The full text is in the <a href="LICENSE">LICENSE</a> file and on <a href="https://polyformproject.org/licenses/noncommercial/1.0.0">polyformproject.org</a>.
</p>

Required Notice: Copyright CramptoStudio, Maxime Peignier, Yanis Herlin, Lucas Treiber-Lustig, Alexis Danrée

| Element | Origin | License |
|---|---|---|
| Font | Pixel Operator 8, by Jayvee Enaguas | CC0 1.0 |
| Game engine | Godot Engine | MIT |
| Sound effects | "Button Press" by DRAGON-STUDIO and "Cashier "ka-ching" sound effect" by u_byub5wd934, via Pixabay | Pixabay Content License |
| Images | Drawn by the team (info, mood and school icons), made with Python scripts written with Claude Code, or generated by AI (Gemini) then pixelated (shop items, highlighter strokes, choice image) | Made for the game |

<p align="justify">
The text of the Godot license and the FreeType notice are shown at the end of the in-game credits. In the game, the credits and the terms of use are in the Settings screen.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       CONTRIBUTORS                                        | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 👥 Contributors

Team work made for the T3 project of the BUT Informatique, at the IUT Robert Schuman.

<div align="center">

[![AgentOutsiders](https://img.shields.io/badge/Alexis_Danrée-AgentOutsiders-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/AgentOutsiders)
[![yherlin67](https://img.shields.io/badge/Yanis_Herlin-yherlin67-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yherlin67)
[![rmax3iu](https://img.shields.io/badge/Maxime_Peignier-rmax3iu-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rmax3iu)
[![lucastreiber](https://img.shields.io/badge/Lucas_Treiber--Lustig-lucastreiber-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/lucastreiber)

</div>
