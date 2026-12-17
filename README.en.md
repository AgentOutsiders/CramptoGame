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
CramptoGame is a pixel art management game about the mental health of students. The player plays a student during a 16 week semester, from the start of the school year in September to Christmas. Every day, they make choices that change their grades, their morale and their money, with one goal: finish the semester without breaking down. The project is made for the T3 project of the BUT Informatique (computer science degree) at the IUT Robert Schuman, based on the PET-H subject (reference repository: <a href="https://git.unistra.fr/erdal-salmane-boudraa-roche/sonic-team">sonic-team</a>).
</p>

> **This project is still in development and is not finished.** The shop does not have its final style yet, and the details of the year mode are still to be decided. The game itself is in French.

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         ABOUT                                             | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🧠 About the project

<p align="justify">
Mental health depends on many factors. Stress and anxiety are common to all students, but social determinants matter a lot: income, housing, family, language and migration status. The game shows these differences through six characters split into three mobility profiles. The game does not give lessons: it shows the rules. Each choice explains why it has its effects, and a choice that is not possible stays visible, greyed out, with its reason.
</p>

| Profile | Definition | Characters |
|---|---|---|
| **Native** | Grew up and went to school in France | Antoine, Inès |
| **Pre-bac mobility** | Came to France before the baccalaureate and passed it here | Elena, Moussa |
| **Post-bac mobility** | Came to France after the baccalaureate, for their studies | Diego, Linh |

<p align="justify">
In each profile, the two characters have very different situations: rent, grant, evening job, residence permit, commute or language. So the mobility profile alone does not tell if the year will be easy.
</p>

How a game goes:

- **Before starting**: the player picks a mode and a character, then a briefing and a tutorial explain the rules and their situation.
- **The days**: from Monday to Friday, the player chooses what they do in the morning and in the evening (classes, revisions, work, paperwork, leisure, rest, family). Before confirming, a window shows the effects of the choice on their stats and money.
- **The unexpected events**: two random events happen each week. The player pays, uses an item from the shop, or loses stats.
- **The Friday test**: every Friday afternoon, a test checks the grades. They need at least 10/20, or the game ends. A report and a curve show the grade of each week.
- **The weekend**: the player picks an activity in their bedroom (revise, go out, rest) and can buy things in the shop.

<br>

The stats of the game:

- **Grades**: a score out of 20, made from knowledge, methodology and attendance. Knowledge is a bit forgotten each week.
- **Morale**: made from social life, hobbies and sleep. If it goes under 20, it is depression.
- **Money**: every 4 weeks, the rent and the subscriptions must be paid. The grant and the help of the parents also come in, if there are any.

<br>

A game can end in five ways:

- **Victory**: all the tests are passed until the end of the semester.
- **Academic failure**: the grades are under 10/20 at a test.
- **Depression**: the morale goes under 20.
- **Rent**: the money is not enough to pay a due date.
- **OQTF** (order to leave France): the residence permit is not renewed in time (for the characters from outside the EU).

<br>

Two game modes:

- **Semester mode**: pass the first semester, from September to Christmas.
- **Year mode**: play both semesters in a row, from September to June.

<br>
<p align="justify">
The game is made with the Godot engine, in GDScript. The animated backgrounds change with the seasons, and the color of the menu highlighter can be chosen in the settings. The code also uses data structures written by hand (stack, queue, linked list, heap and hash table), for example for the queue of the unexpected events of the week.
</p>

| Technology | Use |
|:---:|---|
| ![Godot](https://img.shields.io/badge/Godot_4-478CBF?logo=godotengine&logoColor=white&style=for-the-badge) | Game engine |
| ![GDScript](https://img.shields.io/badge/GDScript-355570?logo=godotengine&logoColor=white&style=for-the-badge) | Game logic and interfaces |
| ![HTML](https://img.shields.io/badge/HTML_CSS_JS-E34F26?logo=html5&logoColor=white&style=for-the-badge) | Website that presents the game |
| ![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white&style=for-the-badge) | Scripts that make some of the images and the PDF of the documentation |
| ![Inno Setup](https://img.shields.io/badge/Inno_Setup-264DE4?style=for-the-badge) | Windows installer |
| ![Debian](https://img.shields.io/badge/.deb_package-A81D33?logo=debian&logoColor=white&style=for-the-badge) | Linux installer |
| ![PlantUML](https://img.shields.io/badge/PlantUML-6DB33F?style=for-the-badge) | UML diagram of the project |

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         PREVIEW                                           | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📸 Preview

**Main menu:**
<div align="center">
  <img src="docs/images/main_menu.jpg" alt="Main menu" width="700"/>
</div>
<br>

**Character select:**
<div align="center">
  <img src="docs/images/character_select.jpg" alt="Character select" width="700"/>
</div>
<br>

**The briefing before starting:**
<div align="center">
  <img src="docs/images/briefing_4.jpg" alt="Briefing of Moussa" width="700"/>
</div>
<br>

**A morning of the week:**
<div align="center">
  <img src="docs/images/morning_4.jpg" alt="Monday morning" width="700"/>
</div>
<br>

**The details of a choice and its effects on the stats:**
<div align="center">
  <img src="docs/images/window_secher_antoine.jpg" alt="Choice details" width="700"/>
</div>
<br>

**An unexpected event:**
<div align="center">
  <img src="docs/images/imprevu.jpg" alt="Unexpected event" width="700"/>
</div>
<br>

**The Friday test:**
<div align="center">
  <img src="docs/images/test_after.jpg" alt="Friday test" width="700"/>
</div>
<br>

**The bedroom during the weekend:**
<div align="center">
  <img src="docs/images/weekend_card.jpg" alt="Weekend" width="700"/>
</div>
<br>

**The shop:**
<div align="center">
  <img src="docs/images/shop.jpg" alt="Shop" width="700"/>
</div>
<br>

**An end of game:**
<div align="center">
  <img src="docs/images/end_victoire.jpg" alt="Victory" width="700"/>
</div>
<br>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          USAGE                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🚀 Run the project

<p align="justify">
You need <a href="https://godotengine.org/download">Godot 4.7</a> (standard version, not the .NET version). In the Godot project manager, click <b>Import</b> and choose the <code>game/project.godot</code> file, then start the game with <b>F5</b>. The game starts on the main menu.
</p>

<p align="justify">
To make the installers, first export the game from Godot (<b>Project > Export</b>). The exported game is written in the <code>build/</code> folder.
</p>

- **Windows**: export with the <b>Windows Desktop</b> preset, then compile `installer/CramptoGame.iss` with Inno Setup.
- **Linux**: export with the <b>Linux</b> preset, then run `bash installer/CramptoGame_deb.sh`. The package is installed with `sudo apt install ./build/installer/cramptogame_1.0.0_amd64.deb`.

<p align="justify">
The website that presents the game is in <code>docs/site/</code>: just open the <code>index.html</code> file in a browser.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       DOCUMENTATION                                       | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📚 Documentation

<p align="justify">
The full documentation of the game is in <a href="docs/documentation.md">docs/documentation.md</a> (also as a PDF, in French). It explains the rules, the six characters, the daily choices, the unexpected events, the shop and the balancing. A technical appendix explains where the rules are in the code and how to add a choice, an event or an item. The PDF is made again with <code>python docs/build_pdf.py</code>.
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
│   ├── reste_a_faire.md         # What is left to do
│   └── uml.puml                 # UML diagram
├── game/                        # Godot project
│   ├── assets/
│   │   ├── background/          # Animated backgrounds (menus, seasons, bedroom, end screens)
│   │   ├── character/           # Characters
│   │   ├── font/                # Font
│   │   ├── item/                # Item icons
│   │   ├── sounds/              # Sound effects
│   │   └── ui/                  # Paper, highlighters, icons, flags, tutorial pictures and theme
│   ├── core/
│   │   ├── autoload/            # Global scripts (GameManager, AudioManager, Highlighter)
│   │   └── containers/          # Data structures (stack, queue, linked list, heap, hash table)
│   ├── data/                    # Game resources (characters, daily choices, events, items)
│   ├── models/                  # Data classes (Choice, Event, Situation, FridayTest, Item, Stat…)
│   ├── ui/                      # One folder per screen, ui/common/ for shared elements
│   ├── export_presets.cfg       # Windows and Linux export presets
│   └── project.godot            # Godot project file
├── installer/
│   ├── CramptoGame.iss          # Windows installer (Inno Setup)
│   └── CramptoGame_deb.sh       # Linux installer (.deb package)
├── LICENSE                      # License of the game
├── README.md                    # Project documentation
└── README.en.md                 # Project documentation in English
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          TO DO                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🛠️ To do

<p align="justify">
The game is still in development. Here are the main things left to do. The full list is in <a href="docs/reste_a_faire.md">docs/reste_a_faire.md</a> (in French).
</p>

```
- Decide what the year mode changes in the second semester.
- Give the shop the same style as the rest of the game.
- Check the sources of the rules taken from real life (grants, residence permit, work
of students from outside the EU).

- Merge the Rework branch into main.
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    LICENSE AND CREDITS                                    | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📜 License and credits

<p align="justify">
CramptoGame is released under the <b>PolyForm Noncommercial 1.0.0</b> license: non commercial use only. The full text is in the <a href="LICENSE">LICENSE</a> file and on <a href="https://polyformproject.org/licenses/noncommercial/1.0.0">polyformproject.org</a>.
</p>

Required Notice: Copyright CramptoStudio, Maxime Peignier, Yanis Herlin, Lucas Treiber-Lustig, Alexis Danrée

| Element | Origin | License |
|---|---|---|
| Font | Pixel Operator 8, by Jayvee Enaguas | CC0 1.0 |
| Game engine | Godot Engine | MIT |
| Sound effects | "Button Press" by DRAGON-STUDIO and "Cashier "ka-ching" sound effect" by u_byub5wd934, via Pixabay | Pixabay Content License |
| Images | Drawn by the team (info, mood and school icons), made with Python scripts written with Claude Code, or generated by AI (Gemini) then pixelated (shop items, highlighter strokes, choice image) | Made for the game |
| Dinosaurs (profile picture of the project) | Arks, [arks.itch.io/dino-characters](https://arks.itch.io/dino-characters), @ArksDigital | Creative Commons Attribution 4.0 International License |

<p align="justify">
The text of the Godot license and the FreeType notice are shown at the end of the in-game credits. In the game, the credits and the terms of use are in the Settings screen.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       CONTRIBUTORS                                        | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 👥 Contributors

Team work by four students, made for the T3 project of the BUT Informatique at the IUT Robert Schuman.

<div align="center">

[![rmax3iu](https://img.shields.io/badge/rmax3iu-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rmax3iu)
[![AgentOutsiders](https://img.shields.io/badge/AgentOutsiders-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/AgentOutsiders)
[![yherlin67](https://img.shields.io/badge/yherlin67-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yherlin67)
[![lucastreiber](https://img.shields.io/badge/lucastreiber-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/lucastreiber)

</div>
