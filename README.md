# CramptoGame

Projet réalisé dans le cadre du T3, en reprise du sujet PET-H.

Dépôt de référence : [sonic-team](https://git.unistra.fr/erdal-salmane-boudraa-roche/sonic-team)

## Objectif pédagogique

La santé mentale dépend de nombreux facteurs.

Même si le stress et l'anxiété sont des problèmes communs, le milieu et les déterminants sociaux influencent grandement la santé mentale et la possibilité de trouble de celle-ci. Ces déterminants incluent notamment les revenus, le mode de cohabitation, le sexe ou le genre, ainsi que le statut migratoire, qu'il soit régularisé, irrégularisé ou lié à une situation de réfugié politique.

## Concept du jeu

But du jeu : garder un certain équilibre entre argent, stress et bons résultats dans les études.

Fin du jeu : passer l'année. Si le temps le permet, un mode infini pourra être ajouté.

Déroulement :
- Le joueur fait des choix, environ deux à trois par semaine, durant la semaine.
- Il gère son temps le week end et peut également effectuer des achats à ce moment là.
- Ces choix impactent ses niveaux d'argent, de stress et de résultats scolaires.
- À la fin de chaque semaine, le joueur consulte son bilan et doit ajuster ses choix pour maintenir ses jauges à l'équilibre.

Les trois branches de statistiques se divisent chacune en plusieurs sous statistiques, détaillées ci dessous.

Moteur de jeu : Godot, en GDScript.

## Statistiques

### Académique
- Scientifique
- Littéraire
- Méthodologie
- Assiduité

### Bien être
- Sommeil
- Vie sociale
- Loisirs
- Stabilité émotionnelle

### Moyens financiers
Cette statistique correspond à l'argent disponible additionné des revenus mensuels, dont sont soustraites les dépenses récurrentes.
- Job à côté
- Aide des parents
- Aide de l'état ou bourse

## Objets

- Moyen de transport
- Moyen de révision
- Divertissement

## Organisation du dépôt

- `docs/` : diagramme UML (`uml.puml`) et règles de nommage (`naming_rules.md`)
- `game/` : projet Godot
  - `assets/` : images, sons et police
    - `background/` : fonds animés (menu, saisons, chambre du week-end)
    - `character/`, `item/`, `event/` : personnages, icônes des objets, images des choix
    - `ui/` : morceaux de papier, surligneurs par couleur, icônes et thème du jeu
  - `core/autoload/` : scripts globaux (GameManager, AudioManager, Highlighter)
  - `models/` : classes de données (Event, Choice, Item, StatModifier, StatType)
  - `data/` : ressources du jeu (personnages, événements, objets)
  - `ui/` : un dossier par écran, `ui/common/` pour les éléments partagés

## Licence et crédits

CramptoGame est distribué sous la licence **PolyForm Noncommercial 1.0.0** : usage non commercial uniquement. Le texte complet est dans le fichier [LICENSE](LICENSE) et sur [polyformproject.org](https://polyformproject.org/licenses/noncommercial/1.0.0).

Required Notice: Copyright CramptoStudio, Maxime Peignier, Yanis Herlin, Lucas Treiber-Lustig, Alexis Danrée

- **Équipe** : Alexis Danrée, Yanis Herlin, Maxime Peignier, Lucas Treiber-Lustig
- **Police d'écriture** : Pixel Operator 8, par Jayvee Enaguas, licence CC0 1.0
- **Moteur de jeu** : Godot Engine, licence MIT
- **Effets sonores** : "Button Press" et "Cash Register Kaching" par DRAGON-STUDIO, via Pixabay, Pixabay Content License
- **Images** : créées par l'équipe avec des scripts Python écrits avec Claude Code, ou générées avec Gemini puis pixélisées

Dans le jeu, les crédits et les conditions d'utilisation sont accessibles depuis l'écran Réglages.
