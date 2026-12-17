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
CramptoGame est un jeu de gestion en pixel art sur la santé mentale des étudiants. Le joueur incarne un étudiant pendant un semestre de 16 semaines, de la rentrée de septembre jusqu'à Noël. Chaque jour, il fait des choix qui influencent sa scolarité, son moral et son argent, avec un seul but : finir le semestre sans craquer. Le projet est réalisé dans le cadre du T3 du BUT Informatique à l'IUT Robert Schuman, en reprise du sujet PET-H (dépôt de référence : <a href="https://git.unistra.fr/erdal-salmane-boudraa-roche/sonic-team">sonic-team</a>).
</p>

> **Ce projet est en cours de développement et n'est pas terminé.** La boutique n'a pas encore son style final, et les détails du mode année restent à décider.

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       À PROPOS                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🧠 À propos du projet

<p align="justify">
La santé mentale dépend de nombreux facteurs. Le stress et l'anxiété sont communs à tous les étudiants, mais les déterminants sociaux pèsent beaucoup : les revenus, le logement, la famille, la langue et le statut migratoire. Le jeu fait vivre ces différences avec six personnages répartis en trois profils de mobilité. Le jeu ne donne pas de leçon : il montre les règles. Chaque choix explique pourquoi il a ces effets, et un choix impossible reste visible, grisé, avec sa raison.
</p>

| Profil | Définition | Personnages |
|---|---|---|
| **Natif** | A grandi et fait toute sa scolarité en France | Antoine, Inès |
| **Mobilité pré-bac** | Est arrivé en France avant le bac et l'a passé ici | Elena, Moussa |
| **Mobilité post-bac** | Est arrivé en France après le bac, pour ses études | Diego, Linh |

<p align="justify">
Dans chaque profil, les deux personnages ont des situations très différentes : loyer, bourse, job du soir, titre de séjour, trajet ou langue. Le profil de mobilité ne suffit donc pas à dire si l'année sera facile.
</p>

Déroulement d'une partie :

- **Avant de commencer** : le joueur choisit son mode et son personnage, puis un briefing et un tutoriel lui expliquent les règles et sa situation.
- **Les journées** : du lundi au vendredi, le joueur choisit ce qu'il fait le matin et le soir (cours, révisions, travail, démarches, loisirs, repos, famille). Avant de valider, une fenêtre montre les effets du choix sur ses statistiques et son argent.
- **Les imprévus** : deux imprévus par semaine arrivent au hasard. Le joueur paie, utilise un objet de la boutique, ou perd des statistiques.
- **Le contrôle du vendredi** : chaque vendredi après-midi, un contrôle vérifie la scolarité. Il faut au moins 10/20, sinon la partie s'arrête. Un relevé et une courbe montrent les notes de chaque semaine.
- **Le week-end** : le joueur choisit une activité dans sa chambre (réviser, sortir, se reposer) et peut faire des achats à la boutique.

<br>

Les statistiques du jeu :

- **Scolarité** : une note sur 20, calculée à partir des connaissances, de la méthodologie et de l'assiduité. Les connaissances s'oublient un peu chaque semaine.
- **Moral** : calculé à partir de la vie sociale, des loisirs et du sommeil. S'il passe sous 20, c'est la dépression.
- **Argent** : toutes les 4 semaines, il faut payer le loyer et les abonnements. On reçoit aussi la bourse et l'aide des parents, s'il y en a.

<br>

La partie peut se terminer de cinq façons :

- **Victoire** : tous les contrôles sont réussis jusqu'à la fin du semestre.
- **Échec scolaire** : la scolarité est sous 10/20 à un contrôle.
- **Dépression** : le moral passe sous 20.
- **Loyer** : l'argent ne suffit pas pour payer une échéance.
- **OQTF** : le titre de séjour n'est pas renouvelé à temps (pour les personnages hors UE).

<br>

Deux modes de jeu :

- **Mode semestre** : réussir son premier semestre, de septembre à Noël.
- **Mode année** : enchaîner les deux semestres, de septembre à juin.

<br>
<p align="justify">
Le jeu est développé avec le moteur Godot, en GDScript. Les fonds animés changent avec les saisons, et la couleur du surligneur des menus se choisit dans les paramètres. Le code utilise aussi des structures de données écrites à la main (pile, file, liste chaînée, tas et table de hachage), par exemple pour la file des imprévus de la semaine.
</p>

| Technologie | Usage |
|:---:|---|
| ![Godot](https://img.shields.io/badge/Godot_4-478CBF?logo=godotengine&logoColor=white&style=for-the-badge) | Moteur de jeu |
| ![GDScript](https://img.shields.io/badge/GDScript-355570?logo=godotengine&logoColor=white&style=for-the-badge) | Logique du jeu et interfaces |
| ![HTML](https://img.shields.io/badge/HTML_CSS_JS-E34F26?logo=html5&logoColor=white&style=for-the-badge) | Site de présentation du jeu |
| ![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white&style=for-the-badge) | Scripts de création de certaines images et du PDF de la documentation |
| ![Inno Setup](https://img.shields.io/badge/Inno_Setup-264DE4?style=for-the-badge) | Installateur Windows |
| ![Debian](https://img.shields.io/badge/Paquet_.deb-A81D33?logo=debian&logoColor=white&style=for-the-badge) | Installateur Linux |
| ![PlantUML](https://img.shields.io/badge/PlantUML-6DB33F?style=for-the-badge) | Diagramme UML du projet |

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        APERÇU                                             | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📸 Aperçu

**Menu principal :**
<div align="center">
  <img src="docs/images/main_menu.jpg" alt="Menu principal" width="700"/>
</div>
<br>

**Choix du personnage :**
<div align="center">
  <img src="docs/images/character_select.jpg" alt="Choix du personnage" width="700"/>
</div>
<br>

**Le briefing avant de commencer :**
<div align="center">
  <img src="docs/images/briefing_4.jpg" alt="Briefing de Moussa" width="700"/>
</div>
<br>

**Un matin de la semaine :**
<div align="center">
  <img src="docs/images/morning_4.jpg" alt="Lundi matin" width="700"/>
</div>
<br>

**Le détail d'un choix et ses effets sur les statistiques :**
<div align="center">
  <img src="docs/images/window_secher_antoine.jpg" alt="Détail d'un choix" width="700"/>
</div>
<br>

**Un imprévu :**
<div align="center">
  <img src="docs/images/imprevu.jpg" alt="Imprévu" width="700"/>
</div>
<br>

**Le contrôle du vendredi :**
<div align="center">
  <img src="docs/images/test_after.jpg" alt="Contrôle du vendredi" width="700"/>
</div>
<br>

**La chambre pendant le week-end :**
<div align="center">
  <img src="docs/images/weekend_card.jpg" alt="Week-end" width="700"/>
</div>
<br>

**La boutique :**
<div align="center">
  <img src="docs/images/shop.jpg" alt="Boutique" width="700"/>
</div>
<br>

**Une fin de partie :**
<div align="center">
  <img src="docs/images/end_victoire.jpg" alt="Victoire" width="700"/>
</div>
<br>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        UTILISATION                                        | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🚀 Lancer le projet

<p align="justify">
Il faut <a href="https://godotengine.org/download">Godot 4.7</a> (version standard, pas la version .NET). Dans le gestionnaire de projets de Godot, cliquer sur <b>Importer</b> et choisir le fichier <code>game/project.godot</code>, puis lancer le jeu avec <b>F5</b>. Le jeu démarre sur le menu principal.
</p>

<p align="justify">
Pour créer les installateurs, il faut d'abord exporter le jeu depuis Godot (<b>Projet > Exporter</b>). Le jeu exporté est écrit dans le dossier <code>build/</code>.
</p>

- **Windows** : exporter avec le preset <b>Windows Desktop</b>, puis compiler `installer/CramptoGame.iss` avec Inno Setup.
- **Linux** : exporter avec le preset <b>Linux</b>, puis lancer `bash installer/CramptoGame_deb.sh`. Le paquet s'installe avec `sudo apt install ./build/installer/cramptogame_1.0.0_amd64.deb`.

<p align="justify">
Le site de présentation du jeu se trouve dans <code>docs/site/</code> : il suffit d'ouvrir le fichier <code>index.html</code> dans un navigateur.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       DOCUMENTATION                                       | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 📚 Documentation

<p align="justify">
La documentation complète du jeu est dans <a href="docs/documentation.md">docs/documentation.md</a> (aussi en PDF). Elle détaille les règles, les six personnages, les choix du jour, les imprévus, la boutique et l'équilibrage. Une annexe technique explique où se trouvent les règles dans le code et comment ajouter un choix, un imprévu ou un objet. Le PDF se régénère avec <code>python docs/build_pdf.py</code>.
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
│   │   ├── background/          # Fonds animés (menus, saisons, chambre, fins de partie)
│   │   ├── character/           # Personnages
│   │   ├── font/                # Police d'écriture
│   │   ├── item/                # Icônes des objets
│   │   ├── sounds/              # Effets sonores
│   │   └── ui/                  # Papier, surligneurs, icônes, drapeaux, images du tutoriel et thème
│   ├── core/
│   │   ├── autoload/            # Scripts globaux (GameManager, AudioManager, Highlighter)
│   │   └── containers/          # Structures de données (pile, file, liste chaînée, tas, table de hachage)
│   ├── data/                    # Ressources du jeu (personnages, choix du jour, imprévus, objets)
│   ├── models/                  # Classes de données (Choice, Event, Situation, FridayTest, Item, Stat…)
│   ├── ui/                      # Un dossier par écran, ui/common/ pour les éléments partagés
│   ├── export_presets.cfg       # Presets d'export Windows et Linux
│   └── project.godot            # Fichier du projet Godot
├── installer/
│   ├── CramptoGame.iss          # Installateur Windows (Inno Setup)
│   └── CramptoGame_deb.sh       # Installateur Linux (paquet .deb)
├── LICENSE                      # Licence du jeu
├── README.md                    # Documentation du projet
└── README.en.md                 # Documentation du projet en anglais
```

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       À VENIR                                             | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🛠️ Reste à faire

<p align="justify">
Le jeu est encore en cours de développement. Voici les principaux points restant à faire. La liste complète est dans <a href="docs/reste_a_faire.md">docs/reste_a_faire.md</a>.
</p>

```
- Décider ce que change le mode année au second semestre.
- Mettre la boutique au même style que le reste du jeu.
- Vérifier les sources des règles tirées du réel (bourses, titre de séjour, travail
des étudiants hors UE).

- Fusionner la branche Rework vers main.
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

Travail réalisé en équipe de quatre dans le cadre du projet T3 du BUT Informatique à l'IUT Robert Schuman.

<div align="center">

[![rmax3iu](https://img.shields.io/badge/rmax3iu-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rmax3iu)
[![AgentOutsiders](https://img.shields.io/badge/AgentOutsiders-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/AgentOutsiders)
[![yherlin67](https://img.shields.io/badge/yherlin67-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yherlin67)
[![lucastreiber](https://img.shields.io/badge/lucastreiber-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/lucastreiber)

</div>
