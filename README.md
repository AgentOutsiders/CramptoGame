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
CramptoGame est un jeu de gestion en pixel art sur la santé mentale des étudiants. Le joueur incarne un étudiant pendant un semestre de 16 semaines, de la rentrée de septembre jusqu'à Noël. Chaque jour, il fait des choix qui changent sa scolarité, son moral et son argent. Son but est de finir le semestre sans craquer. Le projet est réalisé pour le T3 du BUT Informatique à l'IUT Robert Schuman.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       À PROPOS                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🧠 À propos du projet : 

<p align="justify">
La santé mentale dépend de nombreux facteurs. Le stress et l'anxiété touchent tous les étudiants, mais les déterminants sociaux pèsent beaucoup : les revenus, le logement, la famille, la langue et le statut migratoire. Le jeu fait vivre ces différences avec six personnages, répartis en trois profils de mobilité.
</p>

| Profil | Définition | Personnages |
|---|---|---|
| Natif | A grandi et fait toute sa scolarité en France | Antoine, Inès |
| Arrivé avant le bac | Est arrivé en France avant le bac et l'a passé ici | Elena, Moussa |
| Arrivé après le bac | Est arrivé en France après le bac, pour ses études | Diego, Linh | 
<bR>

<p align="justify">
Dans chaque profil, les deux personnages ont des situations très différentes. Leur loyer, leur bourse, leur job du soir, leur titre de séjour, leur trajet ou leur langue changent beaucoup la difficulté. Le jeu ne donne pas de leçon, il montre les règles. Chaque choix explique pourquoi il a ces effets. Un choix impossible reste visible et grisé, avec sa raison.
</p>

---

### Le déroulement d'une partie : 

<p align="justify">
Avant de commencer, le joueur choisit son mode et son personnage. Un briefing et un tutoriel lui expliquent ensuite les règles et sa situation.
</p>

<p align="justify">
Du lundi au vendredi, le joueur choisit ce qu'il fait le matin et le soir. Il peut aller en cours, réviser, travailler, faire ses démarches, sortir, se reposer ou voir sa famille. Avant de valider, une fenêtre lui montre les effets du choix sur ses statistiques et son argent. Deux imprévus arrivent aussi chaque semaine. Le joueur peut payer, utiliser un objet de la boutique ou perdre des statistiques.
</p>

<p align="justify">
Chaque vendredi après midi, un contrôle vérifie la scolarité. Il faut au moins 10 sur 20, sinon la partie s'arrête. Un relevé et une courbe montrent la note de chaque semaine. Le week-end, le joueur choisit une activité dans sa chambre et peut faire des achats à la boutique.
</p>

---

### Les statistiques : 

<p align="justify">
La scolarité est une note sur 20. Elle dépend des connaissances, de la méthodologie et de l'assiduité. Les connaissances s'oublient un peu chaque semaine, il faut donc travailler régulièrement. Le moral dépend de la vie sociale, des loisirs et du sommeil. S'il passe sous 20, c'est la dépression. Pour l'argent, il faut payer le loyer et les abonnements toutes les 4 semaines. Le joueur reçoit aussi sa bourse et l'aide de ses parents, s'il en a.
</p>

---

### Les fins de partie et les modes : 

La partie peut se terminer de cinq façons :

- Une victoire, quand tous les contrôles sont réussis jusqu'à la fin du semestre.
- Un échec scolaire, quand la scolarité est sous 10 sur 20 à un contrôle.
- Une dépression, quand le moral passe sous 20.
- Un loyer impayé, quand l'argent ne suffit pas pour une échéance.
- Une OQTF, quand le titre de séjour n'est pas renouvelé à temps.

<p align="justify">
Le jeu a deux modes. Le mode semestre demande de réussir le premier semestre, de septembre à Noël. Le mode année enchaîne les deux semestres, de septembre à juin.
</p>

---

### Les technologies : 

<p align="justify">
Le jeu est développé avec le moteur Godot, en GDScript. Les fonds animés changent avec les saisons, et la couleur du surligneur des menus se choisit dans les paramètres. Le code utilise aussi des structures de données écrites à la main : une pile, une file, une liste chaînée, un tas et une table de hachage. Par exemple, les imprévus de la semaine sont rangés dans une file.
</p>

| Technologie | Usage |
|:---:|---|
| ![Godot](https://img.shields.io/badge/Godot_4-478CBF?logo=godotengine&logoColor=white&style=for-the-badge) | Moteur de jeu |
| ![GDScript](https://img.shields.io/badge/GDScript-355570?logo=godotengine&logoColor=white&style=for-the-badge) | Logique du jeu et interfaces |
| ![HTML](https://img.shields.io/badge/HTML-E34F26?logo=html5&logoColor=white&style=for-the-badge) | Pages du site de présentation |
| ![CSS](https://img.shields.io/badge/CSS-1572B6?logo=css&logoColor=white&style=for-the-badge) | Style du site de présentation |
| ![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black&style=for-the-badge) | Données et animations du site de présentation |
| ![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white&style=for-the-badge) | Création de certaines images et du PDF de la documentation |
| ![Inno Setup](https://img.shields.io/badge/Inno_Setup-264DE4?style=for-the-badge) | Installateur Windows |
| ![Debian](https://img.shields.io/badge/Paquet_deb-A81D33?logo=debian&logoColor=white&style=for-the-badge) | Installateur Linux |
| ![PlantUML](https://img.shields.io/badge/PlantUML-6DB33F?style=for-the-badge) | Diagramme UML du projet |

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        APERÇU                                             | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📸 Aperçu

Le menu principal :
<div align="center">
  <img src="docs/images/main_menu.jpg" alt="Menu principal" width="700"/>
</div>
<br>

Le choix du personnage :
<div align="center">
  <img src="docs/images/character_select.jpg" alt="Choix du personnage" width="700"/>
</div>
<br>

Le briefing avant de commencer :
<div align="center">
  <img src="docs/images/briefing_4.jpg" alt="Briefing de Moussa" width="700"/>
</div>
<br>

Un matin de la semaine :
<div align="center">
  <img src="docs/images/morning_4.jpg" alt="Lundi matin" width="700"/>
</div>
<br>

Le détail d'un choix et ses effets sur les statistiques :
<div align="center">
  <img src="docs/images/window_secher_antoine.jpg" alt="Détail d'un choix" width="700"/>
</div>
<br>

Un imprévu :
<div align="center">
  <img src="docs/images/imprevu.jpg" alt="Imprévu" width="700"/>
</div>
<br>

Le contrôle du vendredi :
<div align="center">
  <img src="docs/images/test_after.jpg" alt="Contrôle du vendredi" width="700"/>
</div>
<br>

La chambre pendant le week-end :
<div align="center">
  <img src="docs/images/weekend_card.jpg" alt="Week-end" width="700"/>
</div>
<br>

La boutique :
<div align="center">
  <img src="docs/images/shop.jpg" alt="Boutique" width="700"/>
</div>
<br>

Une fin de partie :
<div align="center">
  <img src="docs/images/end_victoire.jpg" alt="Victoire" width="700"/>
</div>
<br>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        UTILISATION                                        | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🚀 Lancer le projet

<p align="justify">
Il faut <a href="https://godotengine.org/download">Godot 4.7</a> dans sa version standard, pas la version .NET. Dans le gestionnaire de projets de Godot, il faut cliquer sur <b>Importer</b> et choisir le fichier game/project.godot. Le jeu se lance ensuite avec la touche F5 et démarre sur le menu principal.
</p>

<p align="justify">
Pour créer les installateurs, il faut d'abord exporter le jeu depuis Godot, avec le menu Projet puis Exporter. Le jeu exporté est écrit dans le dossier build. Pour Windows, on exporte avec le preset Windows Desktop, puis on compile le fichier installer/CramptoGame.iss avec Inno Setup. Pour Linux, on exporte avec le preset Linux, puis on lance le script du paquet :
</p>

```bash
bash installer/CramptoGame_deb.sh
sudo apt install ./build/installer/cramptogame_1.0.0_amd64.deb
```

<p align="justify">
Le site de présentation du jeu se trouve dans le dossier docs/site. Il suffit d'ouvrir son fichier index.html dans un navigateur.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       DOCUMENTATION                                       | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📚 Documentation

<p align="justify">
La documentation complète du jeu se trouve dans <a href="docs/documentation.md">docs/documentation.md</a>, et aussi en PDF. Elle détaille les règles, les six personnages, les choix du jour, les imprévus, la boutique et l'équilibrage. Une annexe technique explique où se trouvent les règles dans le code. Elle montre aussi comment ajouter un choix, un imprévu ou un objet. Le PDF se crée à nouveau avec la commande <code>python docs/build_pdf.py</code>.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    STRUCTURE DU PROJET                                    | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📁 Structure du projet

```text
cramptogame/
├── docs/
│   ├── images/                  # Captures d'écran du jeu
│   ├── site/                    # Site de présentation du jeu
│   ├── build_pdf.py             # Création du PDF de la documentation
│   ├── documentation.md         # Documentation complète du jeu
│   ├── naming_rules.md          # Règles de nommage du code
│   ├── reste_a_faire.md         # Ce qu'il reste à faire
│   └── uml.puml                 # Diagramme UML
├── game/                        # Projet Godot
│   ├── assets/
│   │   ├── background/          # Fonds animés des menus, des saisons, de la chambre et des fins
│   │   ├── character/           # Personnages
│   │   ├── font/                # Police d'écriture
│   │   ├── item/                # Icônes des objets
│   │   ├── sounds/              # Effets sonores
│   │   └── ui/                  # Papier, surligneurs, icônes, drapeaux, tutoriel et thème
│   ├── core/
│   │   ├── autoload/            # Scripts globaux GameManager, AudioManager et Highlighter
│   │   └── containers/          # Pile, file, liste chaînée, tas et table de hachage
│   ├── data/                    # Personnages, choix du jour, imprévus et objets
│   ├── models/                  # Classes de données comme Choice, Event, Situation ou Item
│   ├── ui/                      # Un dossier par écran, et ui/common pour les éléments partagés
│   ├── export_presets.cfg       # Presets d'export pour Windows et Linux
│   └── project.godot            # Fichier du projet Godot
├── installer/
│   ├── CramptoGame.iss          # Installateur Windows avec Inno Setup
│   └── CramptoGame_deb.sh       # Installateur Linux en paquet deb
├── LICENSE                      # Licence du jeu
├── README.md                    # Documentation du projet
└── README.en.md                 # Documentation du projet en anglais
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    LICENCE ET CRÉDITS                                     | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📜 Licence et crédits

### La licence : 

<p align="justify">
CramptoGame est distribué sous la licence <b>PolyForm Noncommercial 1.0.0</b>. Elle autorise seulement un usage non commercial. Le texte complet se trouve dans le fichier <a href="LICENSE">LICENSE</a> et sur <a href="https://polyformproject.org/licenses/noncommercial/1.0.0">polyformproject.org</a>.
</p>

Required Notice: Copyright CramptoStudio, Maxime Peignier, Yanis Herlin, Lucas Treiber-Lustig, Alexis Danrée

---

### Les crédits : 

| Élément | Origine | Licence |
|---|---|---|
| Police d'écriture | Pixel Operator 8, par Jayvee Enaguas | CC0 1.0 |
| Moteur de jeu | Godot Engine | MIT |
| Effets sonores | Button Press par DRAGON-STUDIO et Cashier ka-ching sound effect par u_byub5wd934, sur Pixabay | Pixabay Content License |
| Images | Créées par l'équipe, avec des scripts Python écrits avec Claude Code, ou générées par IA avec Gemini puis pixélisées | Créées pour le jeu |
| Dinosaures de la photo de profil | Arks, aussi appelé @ArksDigital, sur [arks.itch.io](https://arks.itch.io/dino-characters) | Creative Commons Attribution 4.0 International |

<p align="justify">
Dans le jeu, tous les crédits, la licence de Godot, la mention de FreeType et les conditions d'utilisation se trouvent dans l'écran Paramètres.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       CONTRIBUTEURS                                       | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 👥 Contributeurs

Travail réalisé en équipe de quatre pour le projet T3 du BUT Informatique à l'IUT Robert Schuman.

<div align="center">

[![rmax3iu](https://img.shields.io/badge/rmax3iu-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rmax3iu)
[![AgentOutsiders](https://img.shields.io/badge/AgentOutsiders-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/AgentOutsiders)
[![yherlin67](https://img.shields.io/badge/yherlin67-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yherlin67)
[![lucastreiber](https://img.shields.io/badge/lucastreiber-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/lucastreiber)

</div>
