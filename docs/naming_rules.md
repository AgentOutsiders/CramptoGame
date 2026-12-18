# La Casse (Majuscules et Minuscules)
Fichiers et Dossiers (snake_case) : Toujours en minuscules séparés par des tirets du bas. Exemple : student_profile.gd, main_menu.tscn.

Classes et Nœuds (PascalCase) : Chaque mot prend une majuscule, sans espaces. Exemple : GameManager, EventCard.

Variables (snake_case) : Minuscules et tirets du bas. Exemple : current_money, academic_score.

Fonctions (snake_case) : Même chose que les variables, généralement en commençant par un verbe d'action. Exemple : apply_card_effect(), end_week().

Constantes (SCREAMING_SNAKE_CASE) : Tout en majuscules avec des tirets du bas. Exemple : MAX_STRESS = 100, STARTING_MONEY = 500.

Énumérations : Le nom de l'énumération en PascalCase, et ses valeurs en SCREAMING_SNAKE_CASE. Exemple : enum Subject { SCIENCE, LITERATURE, METHODOLOGY }.

# Sémantique et Astuces spécifiques
Variables et méthodes "Privées" (_snake_case) : Si un élément ne doit être manipulé qu'à l'intérieur de son propre script (et non par un autre script), préfixez-le d'un tiret du bas. Exemple : _calculate_weekly_balance(). Note : C'est pour cela que les fonctions natives de Godot s'écrivent _ready() ou _process().

Ce que cela donne dans le projet : voir la partie « Visibilité : public ou privé » plus bas.

Les Booléens (Poser une question) : Préfixez vos variables vrai/faux par is_, has_ ou can_ pour que leur intention soit limpide. Exemple : is_bankrupt, has_transport_pass.

Les Signaux (Verbe au passé) : Nommez-les en snake_case pour décrire un événement qui vient de se produire. Exemple : card_swiped, week_ended, all_pages_seen.

Des noms explicites : Évitez les abréviations mystérieuses. Dans le contexte de votre jeu, préférez well_being_score à wbs, ou emotional_stability à emo_stab.

# Visibilité : public ou privé
GDScript n'a pas de mot-clé public ou private : c'est le nom qui dit la visibilité. Un nom sans tiret du bas est public, un nom qui commence par un tiret du bas (_nom) est privé. La règle de choix est celle du dessus : privé si seul son propre script s'en sert, public si un autre script en a besoin.

## Public (nom sans _)

### Attributs
- L'état de la partie dans GameManager, que tous les écrans lisent ou modifient : money, stats, current_week, selected_character, inventory, end_reason...
- Les réglages des autoloads modifiés par l'écran des paramètres : AudioManager.sfx_volume, Highlighter.current_index.
- Les @export des composants d'interface (ScoresPanel, RoomHotspot, PageCarousel...) : ce sont leurs réglages, fixés dans l'inspecteur par chaque scène qui les utilise.

### Méthodes
- Les méthodes appelées par un autre script : c'est ce que la classe offre aux autres. Exemples : GameManager.start_week(), GameManager.apply_stat_modifier(), ScoresPanel.set_values().
- Les getters : get_price(), get_rent_amount(), has_job()...

## Privé (nom qui commence par _)

### Attributs
- Les nœuds d'un écran (@onready) et son état interne (tweens, index, animation en cours...). Exemples : _choice_container, _screen_intro, _is_changing.
- Dans GameManager, ce qui ne sert qu'à ses propres calculs : _imprevu_slots, _seen_imprevus, _resource_cache.
- Les champs des données fixes chargées depuis un .tres (CharacterData, Choice, ChoiceVariant, Event, Item, StatModifier). Godot partage ces objets et GameManager les garde en cache : le code ne doit jamais les modifier, on les lit avec leurs getters. Ils restent @export, donc modifiables dans l'inspecteur.

### Méthodes
- Les étapes internes d'un script, appelées seulement par ses autres méthodes. Exemples : _pay_rent(), _load_resources(), _build_thumbnails().
- Les fonctions branchées sur un signal : _on_back_pressed(), _on_item_selected().
- Cas à part : les fonctions que Godot appelle lui-même (_ready(), _draw(), _gui_input()) gardent le nom imposé par Godot. C'est l'origine de la convention du tiret du bas.
