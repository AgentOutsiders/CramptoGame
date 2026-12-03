<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         LANGUAGE                                          | -->
<!-- |-------------------------------------------------------------------------------------------| -->
<div align="right">
  <a href="README.md">
    <img src="https://img.shields.io/badge/🇫🇷 Français-1e3a5f?style=for-the-badge" alt="Français"/>
  </a>
  <a href="README.en.md">
    <img src="https://img.shields.io/badge/🇬🇧 English-555555?style=for-the-badge" alt="English"/>
  </a>
</div>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          HEADER                                           | -->
<!-- |-------------------------------------------------------------------------------------------| -->
<h1 align="left">🎓 CramptoGame</h1>

<p align="justify">
CramptoGame est un jeu de gestion en pixel art dans lequel on incarne un étudiant pendant une année scolaire. Semaine après semaine, le joueur fait des choix qui influencent ses résultats, son moral et son porte-monnaie, avec un seul but : passer l'année sans craquer. Le projet est réalisé dans le cadre du T3 du BUT Informatique à l'IUT Robert Schuman, en reprise du sujet PET-H (dépôt de référence : <a href="https://git.unistra.fr/erdal-salmane-boudraa-roche/sonic-team">sonic-team</a>).
</p>

> **Ce projet est en cours de développement et n'est pas terminé.** Certaines parties du jeu, comme la boutique, n'ont pas encore leur style final.

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       À PROPOS                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🧠 À propos du projet

<p align="justify">
La santé mentale dépend de nombreux facteurs. Même si le stress et l'anxiété sont des problèmes communs, le milieu et les déterminants sociaux influencent grandement la santé mentale et la possibilité de trouble de celle-ci. Ces déterminants incluent notamment les revenus, le mode de cohabitation, le sexe ou le genre, ainsi que le statut migratoire. Le jeu fait vivre ces différences à travers quatre personnages aux situations différentes.
</p>

Déroulement d'une partie :

- **Le choix du personnage** : quatre étudiants, chacun avec son histoire, ses statistiques de départ et ses revenus.
- **La semaine** : des événements arrivent pendant la semaine, et le joueur choisit comment y réagir. Chaque choix modifie ses statistiques et son argent, et certains demandent un objet.
- **Le week-end** : le joueur gère son temps dans sa chambre (réviser, se reposer, sortir) et peut faire des achats à la boutique.
- **Le bilan** : à tout moment, le joueur consulte ses résultats et ajuste ses choix pour garder ses jauges à l'équilibre.

<br>

Les statistiques du jeu :

- **Scolarité** : science, littérature, méthodologie et assiduité. Il faut garder au moins 50 pour passer l'année.
- **Moral** : vie sociale, loisirs et sommeil.
- **Porte-monnaie** : l'argent disponible et ce qui entre ou sort chaque mois (job, aide des parents, bourse…).

<br>

Deux modes de jeu :

- **Mode fini** : passer son année, de septembre à juin.
- **Mode infini** : enchaîner les années, avec un minimum à avoir qui monte chaque année.

<br>
<p align="justify">
Le jeu est développé avec le moteur Godot, en GDScript. Les fonds animés changent avec les saisons de l'année scolaire, et la couleur du surligneur des menus se choisit dans les paramètres.
</p>

| Technologie | Usage |
|:---:|---|
| ![Godot](https://img.shields.io/badge/Godot_4-478CBF?logo=godotengine&logoColor=white&style=for-the-badge) | Moteur de jeu |
| ![GDScript](https://img.shields.io/badge/GDScript-355570?logo=godotengine&logoColor=white&style=for-the-badge) | Logique du jeu et interfaces |
| ![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white&style=for-the-badge) | Scripts de création de certaines images |
| ![PlantUML](https://img.shields.io/badge/PlantUML-6DB33F?style=for-the-badge) | Diagramme UML du projet |

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        APERÇU                                             | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📸 Aperçu

**Menu principal :**
<div align="center">
  <img src="docs/readme/main_menu.png" alt="Menu principal" width="700"/>
</div>
<br>

**Choix du mode :**
<div align="center">
  <img src="docs/readme/mode_select.png" alt="Choix du mode" width="700"/>
</div>
<br>

**Choix du personnage :**
<div align="center">
  <img src="docs/readme/character_select.png" alt="Choix du personnage" width="700"/>
</div>
<br>

**Un événement de la semaine :**
<div align="center">
  <img src="docs/readme/event.png" alt="Événement de la semaine" width="700"/>
</div>
<br>

**Le détail d'un choix et ses effets sur les statistiques :**
<div align="center">
  <img src="docs/readme/event_choice.png" alt="Détail d'un choix" width="700"/>
</div>
<br>

**La chambre pendant le week-end :**
<div align="center">
  <img src="docs/readme/weekend.png" alt="Week-end" width="700"/>
</div>
<br>

**Les paramètres :**
<div align="center">
  <img src="docs/readme/settings.png" alt="Paramètres" width="700"/>
</div>
<br>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        UTILISATION                                        | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🚀 Lancer le projet

<p align="justify">
Il faut <a href="https://godotengine.org/download">Godot 4</a> (version standard, pas la version .NET). Dans le gestionnaire de projets de Godot, cliquer sur <b>Importer</b> et choisir le fichier <code>game/project.godot</code>, puis lancer le jeu avec <b>F5</b>. Le jeu démarre sur le menu principal.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    STRUCTURE DU PROJET                                    | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📁 Structure du projet

```text
cramptogame/
├── docs/
│   ├── readme/                  # Images utilisées dans le README
│   ├── naming_rules.md          # Règles de nommage du code
│   └── uml.puml                 # Diagramme UML
├── game/                        # Projet Godot
│   ├── assets/
│   │   ├── background/          # Fonds animés (menus, saisons, chambre du week-end)
│   │   ├── character/           # Personnages
│   │   ├── event/               # Images des choix
│   │   ├── font/                # Police d'écriture
│   │   ├── item/                # Icônes des objets
│   │   ├── sounds/              # Effets sonores
│   │   └── ui/                  # Morceaux de papier, surligneurs par couleur, icônes et thème
│   ├── core/autoload/           # Scripts globaux (GameManager, AudioManager, Highlighter)
│   ├── data/                    # Ressources du jeu (personnages, événements, objets)
│   ├── models/                  # Classes de données (Event, Choice, Item, StatModifier, StatType)
│   ├── ui/                      # Un dossier par écran, ui/common/ pour les éléments partagés
│   └── project.godot            # Fichier du projet Godot
├── LICENSE                      # Licence du jeu
├── README.md                    # Documentation du projet
└── README.en.md                 # Documentation du projet en anglais
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       À VENIR                                             | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🛠️ Reste à faire

<p align="justify">
Le jeu est encore en cours de développement. Voici les principaux points restant à faire :
</p>

```
- Terminer la boucle de jeu complète, de la première semaine jusqu'à la fin de l'année.
- Mettre la boutique au même style que le reste du jeu.
- Ajouter des images pour les choix des événements, qui affichent encore un point
d'interrogation.

- Finir le mode infini.
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    LICENCE ET CRÉDITS                                     | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📜 Licence et crédits

<p align="justify">
CramptoGame est distribué sous la licence <b>PolyForm Noncommercial 1.0.0</b> : usage non commercial uniquement. Le texte complet est dans le fichier <a href="LICENSE">LICENSE</a> et sur <a href="https://polyformproject.org/licenses/noncommercial/1.0.0">polyformproject.org</a>.
</p>

Required Notice: Copyright CramptoStudio, Maxime Peignier, Yanis Herlin, Lucas Treiber-Lustig, Alexis Danrée

| Élément | Origine | Licence |
|---|---|---|
| Police d'écriture | Pixel Operator 8, par Jayvee Enaguas | CC0 1.0 |
| Moteur de jeu | Godot Engine | MIT |
| Effets sonores | "Button Press" par DRAGON-STUDIO et "Cashier "ka-ching" sound effect" par u_byub5wd934, via Pixabay | Pixabay Content License |
| Images | Dessinées par l'équipe (icônes info, humeur et école), créées avec des scripts Python écrits avec Claude Code, ou générées par IA (Gemini) puis pixélisées (objets de la boutique, traits de surligneur, image des choix) | Créées pour le jeu |
| Dinosaures (photo de profil du projet) | Arks, [arks.itch.io/dino-characters](https://arks.itch.io/dino-characters), @ArksDigital | Licence Creative Commons Attribution 4.0 International |

<p align="justify">
Le texte de la licence de Godot et la mention de FreeType sont affichés à la fin des crédits du jeu. Dans le jeu, les crédits et les conditions d'utilisation sont accessibles depuis l'écran Paramètres.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       CONTRIBUTEURS                                       | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 👥 Contributeurs

Travail réalisé en équipe dans le cadre du projet T3 du BUT Informatique, à l'IUT Robert Schuman.

<div align="center">

[![AgentOutsiders](https://img.shields.io/badge/Alexis_Danrée-AgentOutsiders-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/AgentOutsiders)
[![yherlin67](https://img.shields.io/badge/Yanis_Herlin-yherlin67-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yherlin67)
[![rmax3iu](https://img.shields.io/badge/Maxime_Peignier-rmax3iu-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rmax3iu)
[![lucastreiber](https://img.shields.io/badge/Lucas_Treiber--Lustig-lucastreiber-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/lucastreiber)

</div>
