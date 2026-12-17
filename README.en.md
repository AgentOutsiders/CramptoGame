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
CramptoGame is a pixel art management game about the mental health of students. The player plays a student during a semester of 16 weeks, from the start of school in September to Christmas. Every day, they make choices that change their grades, their morale and their money. Their goal is to finish the semester without breaking down. The game itself is in French. The project is made for the T3 project of the BUT Informatique at the IUT Robert Schuman.
</p>

<<<<<<< HEAD
> The game itself is in French.

=======
>>>>>>> 511cacfc3f693731f6c17eb20b4aaf3c8efdf9f6
<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         ABOUT                                             | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🧠 About the project: 

<p align="justify">
Mental health depends on many factors. Stress and anxiety affect all students, but social determinants matter a lot: income, housing, family, language and migration status. The game shows these differences through six characters, split into three mobility profiles.
</p>

| Profile | Definition | Characters |
|---|---|---|
| Native | Grew up and went to school in France | Antoine, Inès |
| Came before the bac | Came to France before the baccalaureate and passed it here | Elena, Moussa |
| Came after the bac | Came to France after the baccalaureate, for their studies | Diego, Linh |
<br>

<p align="justify">
In each profile, the two characters have very different situations. Their rent, their grant, their evening job, their residence permit, their commute or their language change the difficulty a lot. The game does not give lessons, it shows the rules. Each choice explains why it has its effects. A choice that is not possible stays visible and greyed out, with its reason.
</p>

---

### How a game goes: 

<p align="justify">
Before starting, the player chooses a mode and a character. A briefing and a tutorial then explain the rules and their situation.
</p>

<p align="justify">
From Monday to Friday, the player chooses what they do in the morning and in the evening. They can go to class, revise, work, do their paperwork, go out, rest or see their family. Before confirming, a window shows the effects of the choice on their stats and their money. Two unexpected events also happen each week. The player can pay, use an item from the shop or lose stats.
</p>

<p align="justify">
Every Friday afternoon, a test checks the grades. The player needs at least 10 out of 20, or the game ends. A report and a curve show the grade of each week. On the weekend, the player chooses an activity in their bedroom and can buy things in the shop.
</p>

---

### The stats: 

<p align="justify">
The grades are a score out of 20. They depend on knowledge, methodology and attendance. Knowledge is a bit forgotten each week, so the player must work regularly. The morale depends on social life, hobbies and sleep. If it goes under 20, it is depression. For the money, the rent and the subscriptions must be paid every 4 weeks. The player also gets their grant and the help of their parents, if they have any.
</p>

---

### Endings and modes: 

A game can end in five ways:

- A victory, when all the tests are passed until the end of the semester.
- An academic failure, when the grades are under 10 out of 20 at a test.
- A depression, when the morale goes under 20.
- An unpaid rent, when the money is not enough for a due date.
- An OQTF, an order to leave France, when the residence permit is not renewed in time.

<p align="justify">
The game has two modes. The semester mode asks to pass the first semester, from September to Christmas. The year mode plays both semesters in a row, from September to June.
</p>

---

### Technologies: 

<p align="justify">
The game is made with the Godot engine, in GDScript. The animated backgrounds change with the seasons, and the color of the menu highlighter can be chosen in the settings. The code also uses data structures written by hand: a stack, a queue, a linked list, a heap and a hash table. For example, the unexpected events of the week are stored in a queue.
</p>

| Technology | Use |
|:---:|---|
| ![Godot](https://img.shields.io/badge/Godot_4-478CBF?logo=godotengine&logoColor=white&style=for-the-badge) | Game engine |
| ![GDScript](https://img.shields.io/badge/GDScript-355570?logo=godotengine&logoColor=white&style=for-the-badge) | Game logic and interfaces |
| ![HTML](https://img.shields.io/badge/HTML-E34F26?logo=html5&logoColor=white&style=for-the-badge) | Pages of the website |
| ![CSS](https://img.shields.io/badge/CSS-1572B6?logo=css&logoColor=white&style=for-the-badge) | Style of the website |
| ![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black&style=for-the-badge) | Data and animations of the website |
| ![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white&style=for-the-badge) | Making some images and the PDF of the documentation |
| ![Inno Setup](https://img.shields.io/badge/Inno_Setup-264DE4?style=for-the-badge) | Windows installer |
| ![Debian](https://img.shields.io/badge/deb_package-A81D33?logo=debian&logoColor=white&style=for-the-badge) | Linux installer |
| ![PlantUML](https://img.shields.io/badge/PlantUML-6DB33F?style=for-the-badge) | UML diagram of the project |

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         PREVIEW                                           | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📸 Preview

The main menu:
<div align="center">
  <img src="docs/images/main_menu.jpg" alt="Main menu" width="700"/>
</div>
<br>

The character select:
<div align="center">
  <img src="docs/images/character_select.jpg" alt="Character select" width="700"/>
</div>
<br>

The briefing before starting:
<div align="center">
  <img src="docs/images/briefing_4.jpg" alt="Briefing of Moussa" width="700"/>
</div>
<br>

A morning of the week:
<div align="center">
  <img src="docs/images/morning_4.jpg" alt="Monday morning" width="700"/>
</div>
<br>

The details of a choice and its effects on the stats:
<div align="center">
  <img src="docs/images/window_secher_antoine.jpg" alt="Choice details" width="700"/>
</div>
<br>

An unexpected event:
<div align="center">
  <img src="docs/images/imprevu.jpg" alt="Unexpected event" width="700"/>
</div>
<br>

The Friday test:
<div align="center">
  <img src="docs/images/test_after.jpg" alt="Friday test" width="700"/>
</div>
<br>

The bedroom during the weekend:
<div align="center">
  <img src="docs/images/weekend_card.jpg" alt="Weekend" width="700"/>
</div>
<br>

The shop:
<div align="center">
  <img src="docs/images/shop.jpg" alt="Shop" width="700"/>
</div>
<br>

An end of game:
<div align="center">
  <img src="docs/images/end_victoire.jpg" alt="Victory" width="700"/>
</div>
<br>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          USAGE                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🚀 Run the project

<p align="justify">
You need the standard version of <a href="https://godotengine.org/download">Godot 4.7</a>, not the .NET version. In the Godot project manager, click <b>Import</b> and choose the game/project.godot file. The game then starts with the F5 key, on the main menu.
</p>

<p align="justify">
To make the installers, first export the game from Godot, with the Project menu then Export. The exported game is written in the build folder. For Windows, export with the Windows Desktop preset, then compile the installer/CramptoGame.iss file with Inno Setup. For Linux, export with the Linux preset, then run the package script:
</p>

```bash
bash installer/CramptoGame_deb.sh
sudo apt install ./build/installer/cramptogame_1.0.0_amd64.deb
```

<p align="justify">
The website that presents the game is in the docs/site folder. Just open its index.html file in a browser.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       DOCUMENTATION                                       | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📚 Documentation

<p align="justify">
The full documentation of the game is in <a href="docs/documentation.md">docs/documentation.md</a>, and also as a PDF. It is in French. It explains the rules, the six characters, the daily choices, the unexpected events, the shop and the balancing. A technical appendix explains where the rules are in the code. It also shows how to add a choice, an event or an item. The PDF is made again with the command <code>python docs/build_pdf.py</code>.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                     PROJECT STRUCTURE                                     | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📁 Project structure

```text
cramptogame/
├── docs/
│   ├── images/                  # Screenshots of the game
│   ├── site/                    # Website that presents the game
│   ├── build_pdf.py             # Makes the PDF of the documentation
│   ├── documentation.md         # Full documentation of the game
│   ├── naming_rules.md          # Naming rules of the code
│   └── uml.puml                 # UML diagram
├── game/                        # Godot project
│   ├── assets/
│   │   ├── background/          # Animated backgrounds of the menus, seasons, bedroom and endings
│   │   ├── character/           # Characters
│   │   ├── font/                # Font
│   │   ├── item/                # Item icons
│   │   ├── sounds/              # Sound effects
│   │   └── ui/                  # Paper, highlighters, icons, flags, tutorial and theme
│   ├── core/
│   │   ├── autoload/            # Global scripts GameManager, AudioManager and Highlighter
│   │   └── containers/          # Stack, queue, linked list, heap and hash table
│   ├── data/                    # Characters, daily choices, events and items
│   ├── models/                  # Data classes like Choice, Event, Situation or Item
│   ├── ui/                      # One folder per screen, and ui/common for shared elements
│   ├── export_presets.cfg       # Export presets for Windows and Linux
│   └── project.godot            # Godot project file
├── installer/
│   ├── CramptoGame.iss          # Windows installer with Inno Setup
│   └── CramptoGame_deb.sh       # Linux installer as a deb package
├── LICENSE                      # License of the game
├── README.md                    # Project documentation
└── README.en.md                 # Project documentation in English
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    LICENSE AND CREDITS                                    | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📜 License and credits

### The license: 

<p align="justify">
CramptoGame is released under the <b>PolyForm Noncommercial 1.0.0</b> license. It only allows non commercial use. The full text is in the <a href="LICENSE">LICENSE</a> file and on <a href="https://polyformproject.org/licenses/noncommercial/1.0.0">polyformproject.org</a>.
</p>

Required Notice: Copyright CramptoStudio, Maxime Peignier, Yanis Herlin, Lucas Treiber-Lustig, Alexis Danrée

---

### The credits: 

| Element | Origin | License |
|---|---|---|
| Font | Pixel Operator 8, by Jayvee Enaguas | CC0 1.0 |
| Game engine | Godot Engine | MIT |
| Sound effects | Button Press by DRAGON-STUDIO and Cashier ka-ching sound effect by u_byub5wd934, on Pixabay | Pixabay Content License |
| Images | Made by the team, with Python scripts written with Claude Code, or generated by AI with Gemini then pixelated | Made for the game |
| Dinosaurs of the profile picture | Arks, also known as @ArksDigital, on [arks.itch.io](https://arks.itch.io/dino-characters) | Creative Commons Attribution 4.0 International |

<p align="justify">
In the game, all the credits, the Godot license, the FreeType notice and the terms of use are in the Settings screen.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       CONTRIBUTORS                                        | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 👥 Contributors

Team work by four students for the T3 project of the BUT Informatique at the IUT Robert Schuman.

<div align="center">

[![rmax3iu](https://img.shields.io/badge/rmax3iu-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rmax3iu)
[![AgentOutsiders](https://img.shields.io/badge/AgentOutsiders-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/AgentOutsiders)
[![yherlin67](https://img.shields.io/badge/yherlin67-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yherlin67)
[![lucastreiber](https://img.shields.io/badge/lucastreiber-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/lucastreiber)

</div>
