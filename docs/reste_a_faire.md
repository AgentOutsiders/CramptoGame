# CramptoGame · Ce qu'il reste à faire

Ce document résume ce qu'il reste à faire, à vérifier et à décider sur le projet, à la date du 12 décembre 2026 (branche `Rework`). Le détail des règles est dans la [documentation complète](documentation.md).

La colonne **Fait** sert de liste à cocher pour l'équipe.

## 1. À faire avant le rendu

| Fait | Tâche | Détail | Où |
|---|---|---|---|
| ☐ | Commiter la refonte | Toute la refonte (personnages, choix, imprévus, écrans, règles de situation) et le dossier `docs/` ne sont pas encore commités sur la branche `Rework` | dépôt git |
| ☐ | Mettre à jour le README | Il décrit encore l'ancienne version : quatre personnages, une année, un mode infini | `README.md` |
| ☐ | Régler le « Kit de réparation vélo » | Cet objet de la boutique n'a ni bonus ni usage dans un imprévu : lui donner un rôle ou le retirer | `data/item/bike_repair_kit.tres` |
| ☐ | Fusionner vers `main` | Une fois la refonte validée, ouvrir une merge request de `Rework` vers `main` | GitLab |

## 2. À vérifier : les règles tirées du réel

Les règles inspirées de la réalité sont marquées dans le code par un commentaire **`TODO à vérifier`**. Il faut confirmer les sources avant la présentation, et assumer à l'oral les valeurs qui sont des choix de jeu.

| Fait | Règle | Dans le jeu | À vérifier | Où |
|---|---|---|---|---|
| ☐ | Travail des étudiants hors UE | 3 travaux par semaine au plus | 964 heures par an (60 % de la durée légale), environ 20 h par semaine | `game_manager.gd` |
| ☐ | Bourse CROUS et assiduité | Suspendue au 4ᵉ cours séché | Obligation d'assiduité, suspension possible. Le chiffre 4 est un choix de jeu | `game_manager.gd` |
| ☐ | Montant de la bourse CROUS | 260 € toutes les 4 semaines | De 1 450 € à 6 300 € par an selon l'échelon, sur 10 mois | `character_data.gd` |
| ☐ | Bourse au mérite | 12/20 en semaine 8, sinon −50 % | Une moyenne minimale est souvent demandée. Le seuil et la baisse sont des choix de jeu | `game_manager.gd` |
| ☐ | Validation du semestre | 10/20 de moyenne | 10/20 avec compensation entre les matières | `game_manager.gd` |
| ☐ | Délai avant la préfecture | 1 semaine après le dossier | Le délai varie selon les préfectures | `game_manager.gd` |
| ☐ | Prix du renouvellement | 75 € | 50 € de taxe + 25 € de droit de timbre | `game_manager.gd` |
| ☐ | Quand renouveler | Avant la semaine limite | Sur l'ANEF, entre 4 et 2 mois avant la fin du titre | `end_game.gd` |
| ☐ | Citoyens de l'UE | Pas de titre de séjour | Loi du 26 novembre 2003, directive 2004/38/CE, CESEDA L.233-1 | `situation.gd` |

## 3. À décider en équipe

| Fait | Question | Ce qu'il faut savoir |
|---|---|---|
| ☐ | Que change le **mode année** au second semestre ? | Aujourd'hui, seul un point de moins aux contrôles change. À décider : un deuxième titre de séjour, de nouveaux décors, d'autres règles… |
| ☐ | Garder ou ajuster l'**équilibrage** ? | En jouant sérieusement, on gagne avec tout le monde. Antoine est le plus dur en jeu « équilibré » (55 % de victoires). Diego a la moyenne la plus juste (10,9). Voir la partie 12 de la documentation |
| ☐ | Une règle pour la **discrimination** vécue par Inès ? | Sa description en parle (stages), mais aucune règle du jeu ne la montre encore |
| ☐ | Une image pour la défaite **OQTF** ? | Les autres défaites ont leur décor ; l'OQTF garde celui de la saison |
| ☐ | Le **style final de la boutique** | La boutique n'a pas encore le style des autres écrans |
| ☐ | Les **anciens événements des personnages** | Les 24 événements propres aux personnages ont été supprimés. Leurs idées sont en partie devenues des règles ; les fichiers restent dans l'historique git |

## 4. À garder à jour

| Fait | Quoi | Quand |
|---|---|---|
| ☐ | La documentation (`docs/documentation.md`) puis son PDF : `python docs/build_pdf.py` | À chaque changement de règle, de personnage, de choix, d'imprévu ou d'objet |
| ☐ | Les données du site (`docs/site/data.js`), qui sont une copie des données du jeu | À chaque changement d'un personnage, d'un choix, d'un imprévu ou d'un objet |
| ☐ | Les règles recopiées dans le site (`docs/site/app.js`, en haut du fichier) | À chaque changement d'une constante de `game_manager.gd` |
| ☐ | Ce document : `python docs/build_pdf.py docs/reste_a_faire.md` | Quand une tâche est faite ou qu'une nouvelle apparaît |
