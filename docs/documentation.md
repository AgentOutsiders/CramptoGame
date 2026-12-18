# CramptoGame — Documentation du jeu

> **À qui s'adresse ce document ?** À toute l'équipe, pour comprendre le jeu dans sa version finale (décembre 2026) : son but, ses règles, le déroulé d'une partie, les six personnages et ce qui les distingue. Une annexe technique explique où se trouvent les règles dans le code et comment les modifier.
>
> Tous les chiffres de ce document viennent directement des fichiers du jeu (`core/autoload/game_manager.gd`, `data/…`). Si un chiffre change dans le jeu, il faut le changer ici aussi.

## Sommaire

1. [Le jeu en bref](#1-le-jeu-en-bref)
2. [Les écrans avant la partie](#2-les-écrans-avant-la-partie)
3. [Les jauges : scolarité, moral, argent](#3-les-jauges-scolarité-moral-argent)
4. [Le déroulé d'une partie](#4-le-déroulé-dune-partie)
5. [Les choix du jour](#5-les-choix-du-jour)
6. [Les imprévus](#6-les-imprévus)
7. [Le week-end et la boutique](#7-le-week-end-et-la-boutique)
8. [Les règles de situation](#8-les-règles-de-situation)
9. [La fin de la partie](#9-la-fin-de-la-partie)
10. [Les six personnages](#10-les-six-personnages)
11. [Les personnages comparés](#11-les-personnages-comparés)
12. [L'équilibrage](#12-léquilibrage)
13. [Les règles tirées du réel](#13-les-règles-tirées-du-réel)
14. [Limites et pistes](#14-limites-et-pistes)
15. [Annexe A — Documentation technique](#annexe-a-documentation-technique)
16. [Annexe B — Glossaire](#annexe-b-glossaire)

---

## 1. Le jeu en bref

### 1.1 Le principe

CramptoGame est un jeu de gestion en pixel art sur la **santé mentale des étudiants**. Le joueur incarne un étudiant pendant **un semestre de 16 semaines**, de la rentrée de septembre jusqu'à Noël.

Chaque jour de la semaine, il choisit ce qu'il fait **le matin** et **le soir** : aller en cours, réviser, travailler, voir des amis, dormir, appeler sa famille, faire ses démarches… Chaque choix modifie ses statistiques et son argent. Deux **imprévus** par semaine viennent perturber ses plans. Chaque **vendredi après-midi**, un contrôle vérifie sa **scolarité** : il faut au moins 10/20. Le **week-end**, il choisit une activité dans sa chambre et peut faire des achats à la boutique.

### 1.2 Le but

Finir le semestre en tenant les trois équilibres à la fois :

| Équilibre | Ce qu'il faut tenir | Sinon… |
|---|---|---|
| **Études** | Une scolarité d'au moins **10/20** à chaque contrôle du vendredi | Défaite immédiate « échec scolaire » |
| **Moral** | Un moral qui ne descend **jamais sous 20** | Défaite immédiate « dépression » |
| **Argent** | Assez d'argent à chaque échéance (toutes les **4 semaines**) pour payer le loyer et les abonnements | Défaite « loyer » |
| **Titre de séjour** (Moussa et Diego) | Renouveler son titre de séjour avant la date limite | Défaite « OQTF » |

### 1.3 Le message du jeu

La santé mentale dépend de nombreux facteurs. Le stress et l'anxiété sont communs à tous les étudiants, mais les **déterminants sociaux** pèsent beaucoup : les revenus, le logement, la famille, la langue, le statut migratoire. Le jeu fait vivre ces différences avec **six personnages** répartis en **trois profils de mobilité** :

| Profil | Définition | Personnages |
|---|---|---|
| **Natif** | A grandi et fait toute sa scolarité en France | Antoine, Inès |
| **Mobilité pré-bac** | Arrivé en France avant le bac, l'a passé ici | Elena, Moussa |
| **Mobilité post-bac** | Arrivé en France après le bac, pour ses études | Diego, Linh |

Dans chaque profil, les deux personnages ont des situations très différentes. On voit ainsi que le profil de mobilité ne suffit pas : la nationalité (Union européenne ou non), l'argent de la famille, le logement ou la langue changent beaucoup la difficulté.

Le jeu ne donne pas de leçon : il **montre** les règles. Chaque choix explique **pourquoi** il a ces effets, et un choix impossible reste visible, grisé, avec sa raison (« Tu n'as pas de job fixe », « Réservé aux étudiants qui ont un titre de séjour »…).

### 1.4 Ce qui a changé avec la refonte

La refonte de décembre 2026 suit les retours de l'enseignant. Les grandes différences avec la version précédente :

| Avant | Après la refonte |
|---|---|
| Une année scolaire | Un **semestre de 16 semaines** (mode semestre), ou **deux semestres** (mode année) |
| Des événements libres pendant la semaine | **Deux choix par jour** (matin et soir), du lundi au vendredi, rangés en **catégories** |
| Une scolarité à garder au-dessus de 50 | Une **scolarité sur 20**, vérifiée par un **contrôle chaque vendredi** : sous 10/20, la partie s'arrête |
| Deux stats de savoir (Science, Littérature) | Une seule : les **Connaissances** |
| Des personnages qui diffèrent surtout par leurs stats | Des personnages qui diffèrent par leur **situation** : logement, aide des parents, job, titre de séjour, langue |
| Des événements propres à chaque personnage | **32 imprévus** communs, tirés au hasard (2 par semaine) ; la personnalisation passe par les choix du jour |
| Un mode infini | Un **mode année** (deux semestres à la suite) |
| — | Les règles tirées du réel sont expliquées dans les commentaires du code, avec leur source (voir 13) |

Le week-end n'a pas changé.

---

## 2. Les écrans avant la partie

Le parcours avant la première semaine :

**Menu principal → Choix du mode → Choix du personnage → Briefing « Avant de commencer » → Semaine 1**

![Menu principal](images/main_menu.jpg)

Le **menu principal** propose « Jouer », « Paramètres » (volume, couleur du surligneur, crédits et conditions d'utilisation) et « Quitter ».

![Choix du mode](images/mode_select.jpg)

Le **choix du mode** :

- **Mode semestre** : « Réussis ton premier semestre, de la rentrée de septembre jusqu'à Noël. »
- **Mode année** : « Enchaîne les deux semestres, de septembre à juin. »

![Choix du personnage](images/character_select.jpg)

Le **choix du personnage** : les six vignettes sont en bas, groupées par profil de mobilité (Antoine, Inès · Elena, Moussa · Linh, Diego). Le personnage sélectionné apparaît en grand, avec son nom, son profil, sa description, ses statistiques de départ et son argent de départ. À côté du profil, un **drapeau de l'Union européenne** : barré pour les personnages hors UE. Au survol, il rappelle ce que ça change (titre de séjour, limite de travail).

![Briefing de Moussa : la page « Ta situation »](images/briefing_4.jpg)

Le **briefing « Avant de commencer »** résume en quatre pages ce qu'il faut savoir avant de jouer :

- **Scolarité** : les stats qui forment la scolarité, et la règle du contrôle : « Chaque vendredi, le contrôle vérifie ta scolarité : si elle est sous le trait, la partie s'arrête. Tu as toute la semaine pour la faire remonter. »
- **Moral** : les stats qui forment le moral, et le trait à ne pas franchir.
- **Ta situation** : l'argent de départ, un tableau de ce qui part et arrive **toutes les 4 semaines** (loyer ou famille d'accueil, aide au logement, part payée par les parents) avec le total, puis les règles propres au personnage (logement, job, limite de travail, titre de séjour, langue).
- **Ce qui baisse tout seul chaque semaine** : le tableau de la partie 3.4.

---

## 3. Les jauges : scolarité, moral, argent

### 3.1 Les six statistiques

| Stat | Type | Valeurs | Sert à calculer |
|---|---|---|---|
| **Connaissances** | Jauge | 0 à 100 | Scolarité (ce qu'on sait) |
| **Méthodologie** | Multiplicateur | ×0,50 à ×2,00 | Scolarité (travail) |
| **Assiduité** | Multiplicateur | ×0,50 à ×2,00 | Scolarité (travail) |
| **Vie sociale** | Jauge | 0 à 100 | Moral |
| **Loisirs** | Jauge | 0 à 100 | Moral |
| **Sommeil** | Multiplicateur | ×0,50 à ×2,00 | Moral |

Les jauges vont de 0 à 100. Les multiplicateurs vont de ×0,50 à ×2,00 et multiplient le reste : un bon sommeil ou une bonne assiduité comptent donc beaucoup.

### 3.2 La scolarité et le contrôle du vendredi

La **scolarité** est une note sur 20 qui résume les trois stats d'études :

**Scolarité** = Connaissances × moyenne(Méthodologie, Assiduité) ÷ 5, bornée entre 0 et 20.

Des connaissances de 50 avec un travail de ×1,00 donnent 10/20. La méthode et l'assiduité multiplient ce qu'on sait : avec un travail de ×1,40, 36 de connaissances suffisent ; avec ×0,80, il en faut 63.

**Exemple** (Moussa au départ) : Connaissances 55. Méthodologie ×1,00 et Assiduité ×1,10 donnent un travail de ×1,05. Sa scolarité vaut 55 × 1,05 ÷ 5 = **11,6/20**.

**Connaissances nécessaires pour 10/20, selon le travail :**

| Travail (moyenne de la méthodologie et de l'assiduité) | ×0,80 | ×0,90 | ×1,00 | ×1,10 | ×1,20 | ×1,30 | ×1,40 | ×1,50 |
|---|---|---|---|---|---|---|---|---|
| Connaissances | 63 | 56 | 50 | 46 | 42 | 39 | 36 | 34 |

Chaque vendredi, entre le choix du matin et celui du soir, le joueur passe un **contrôle**. Il n'y a **pas de hasard** : le contrôle vérifie la scolarité du moment.

- Une scolarité d'au moins **10/20** (arrondie au dixième, comme elle est écrite) : le contrôle est **réussi**, la semaine continue.
- Une scolarité sous 10/20 : **échec**, la partie s'arrête sur la défaite **« échec scolaire »**, sans attendre la fin du semestre.

![Contrôle : avant de passer la copie](images/test_before.jpg)

En arrivant sur l'écran, la copie ne montre pas la scolarité : elle affiche « ?/20 » et le rappel « Il faut au moins 10/20 de scolarité pour réussir le contrôle. Sinon, la partie s'arrête. » Le joueur clique sur **« Passer le contrôle »** : la copie tremble (« Tu écris ta copie... »), la scolarité s'écrit en comptant, puis un tampon **« Réussi »** (vert) ou **« Échec »** (rouge) tombe en dessous.

![Contrôle : la scolarité, le tampon et le relevé](images/test_after.jpg)

À droite, le **relevé des contrôles** liste la scolarité de chaque vendredi du semestre (la dernière est surlignée, celles sous 10 sont en rouge), puis le nombre de contrôles réussis et le rappel « Chaque vendredi, il faut au moins 10/20 de scolarité. ». Sous le tampon, une ligne dit où en est le semestre : « Encore 11 contrôles avant la fin du semestre. », « C'était le dernier contrôle : ton semestre est validé. » ou, après un échec, « Il fallait au moins 10/20 de scolarité : la partie s'arrête. ». Le bouton devient « Continuer » : il mène au vendredi soir, ou à l'écran de défaite après un échec.

La scolarité se voit à tout moment, avec sa valeur sur 20 (« 12,1 / 20 ») : dans la fenêtre « Mes résultats », dans la fenêtre de chaque choix (avant → après) et sur les cartes du week-end. Sa barre a un trait blanc à 10 ; elle est verte à partir de 12, orange entre 10 et 12, rouge sous 10. Le joueur sait donc avant le vendredi s'il est en danger, et il a toute la semaine pour se rattraper.

### 3.3 Le moral

**Moral** = moyenne(Vie sociale, Loisirs) × Sommeil, borné entre 0 et 100.

Si le moral passe **sous 20**, c'est la **dépression** : la partie s'arrête tout de suite. Le moral est vérifié après chaque changement de stat et au début de chaque semaine.

**Exemple** (Diego au départ) : Vie sociale 25 et Loisirs 40 donnent 32,5. Avec un sommeil de ×0,95, le moral vaut 30,9 : Diego commence assez près du seuil.

### 3.4 Ce qui baisse tout seul chaque semaine

Au début de chaque semaine, le temps fait son œuvre :

| Stat | Ce qui se passe chaque semaine | Ce que ça veut dire |
|---|---|---|
| Connaissances | Elles perdent **50 % de ce qu'elles ont au-dessus de 40** | On oublie ce qu'on ne révise pas. Sans travail, elles redescendent vers 40 |
| Méthodologie, Assiduité | Elles reviennent de **25 % vers ×1,00** | Les bonnes habitudes doivent être entretenues |
| Vie sociale, Loisirs | Elles perdent **0,5 point** | On voit un peu moins ses amis et on a moins de temps pour se détendre |
| Sommeil | Ne change pas tout seul | Seuls les choix le font bouger |

Les bonus des objets achetés à la boutique restent acquis : le « plancher » de 40 et la valeur normale de ×1,00 incluent ces bonus.

**Conséquence pratique** : si le joueur gagne chaque semaine *G* points de connaissances, elles repartent chaque lundi d'environ **40 + G** et montent jusqu'à **40 + 2 × G** à la fin de la semaine. Le contrôle tombe le vendredi après-midi, après les cinq cours mais avant la révision du vendredi soir et le week-end :

| Rythme | Connaissances le lundi | Au contrôle | Scolarité au contrôle (travail ×1,00) |
|---|---|---|---|
| Ni cours ni révision | 40 | 40 | 8,0/20 : échec |
| Un cours chaque matin (+10 par semaine) | 50 | 60 | 12,0/20 |
| Un cours chaque matin et une révision chaque soir (+20 par semaine) | 60 | 78 | 15,6/20 |

Les connaissances de départ (52 à 60) fondent donc vite si on ne travaille pas : en quelques semaines sans cours, la scolarité passe sous 10.

### 3.5 L'argent

L'argent sert à payer les sorties, certains imprévus, le rendez-vous à la préfecture et les achats de la boutique. Surtout, **toutes les 4 semaines** (à la fin des semaines 4, 8, 12 et 16), le jeu fait les comptes :

- on paie le **loyer** (ou la famille d'accueil) et les **abonnements** de la boutique ;
- on reçoit l'**aide au logement** ou la **part payée par les parents**, s'il y en a.

Si l'argent ne suffit pas pour ce paiement, c'est la défaite **« loyer »**.

![Étiquette du porte-monnaie d'Elena et sa bulle](images/tooltip_money_elena.jpg)

En haut à droite de l'écran, l'**étiquette du porte-monnaie** montre :

- l'argent actuel, en **vert** s'il couvre au moins deux échéances, en **orange** s'il en couvre une, en **rouge** en dessous (toujours vert quand le total des 4 semaines est positif) ;
- la ligne **« Par mois »** : le total de ce qui part et arrive toutes les 4 semaines ;
- au survol, une bulle qui détaille chaque ligne et dit quand tombe le prochain paiement.

Sous le porte-monnaie, l'**étiquette de situation** n'apparaît que pour les personnages qui ont un titre de séjour à renouveler (Moussa et Diego) : la date limite et la prochaine étape à faire. Au survol, elle détaille les deux étapes.

![Étiquette de situation de Moussa : ses parents ont envoyé le dossier](images/tooltip_situation_moussa.jpg)

![Étiquette de situation de Diego : deux soirs de dossier à faire seul](images/tooltip_situation_diego.jpg)

---

## 4. Le déroulé d'une partie

### 4.1 Un semestre

Un semestre dure **16 semaines**. Le décor change avec les saisons : rentrée de septembre, automne, pluie, nuit d'Halloween, brouillard de novembre, premières neiges et nuit de Noël au premier semestre ; hiver, dégel, printemps, arc-en-ciel, été et lucioles au second.

```
Semaine :  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16
Contrôle : x  x  x  x  x  x  x  x  x  x  x  x  x  x  x  x  scolarité ≥ 10/20, sinon échec scolaire
Paiement :          €           €           €           €
Titre de séjour :         Diego ▲     Moussa ▲
Fin :                                                   ▲ semestre validé
```

### 4.2 Une semaine

| Moment | Ce qui se passe |
|---|---|
| **Lundi matin** | Animation « Semaine X ». Premier choix de la semaine |
| **Chaque matin et chaque soir, du lundi au vendredi** | Parfois un **imprévu** d'abord, puis **un choix** parmi les cartes du moment |
| **Vendredi après-midi** | Le **contrôle**, entre le choix du matin et celui du soir : il faut au moins 10/20 de scolarité, sinon la partie s'arrête |
| **Samedi-dimanche** | Le **week-end** : une activité dans la chambre (qui termine le week-end), plus la boutique et les résultats si on veut |

Soit **10 choix par semaine**, **160 par semestre**, et **2 imprévus par semaine**.

![Lundi matin de Moussa](images/morning_4.jpg)

Le soir, un voile bleu tombe sur le décor et les cartes du soir remplacent celles du matin.

![Lundi soir de Moussa](images/evening_4.jpg)

En haut de l'écran : la semaine et le moment (« Semaine 1/16, Lundi matin »), la frise des jours, le porte-monnaie et l'étiquette de situation. En bas à gauche : le bouton **« Mes résultats »**, qui ouvre à tout moment la fenêtre des stats.

![Fenêtre « Mes résultats »](images/scores_window.jpg)

### 4.3 Ce qui se passe entre deux semaines

Le contrôle du vendredi a déjà vérifié la scolarité : un échec arrête la partie tout de suite. Quand le joueur choisit son activité du week-end, le jeu vérifie ensuite, dans cet ordre :

1. **Paiement** (fin des semaines 4, 8, 12, 16) : si l'argent ne couvre pas l'échéance → défaite **« loyer »**.
2. **Titre de séjour** : si la date limite est atteinte et que le titre n'est pas renouvelé → défaite **« OQTF »**.
3. **Fin du semestre** (semaine 16) : tous les contrôles ont été réussis, donc **victoire** (ou passage au second semestre en mode année).
4. **Usure de la semaine** (voir 3.4), puis vérification du **moral**.
5. Nouvelle semaine : la boutique change ses objets, les deux moments d'imprévu sont tirés au hasard. Pour Moussa, les parents envoient le dossier du titre de séjour au début de la semaine 1.

### 4.4 Mode semestre et mode année

| | Mode semestre | Mode année |
|---|---|---|
| Durée | 16 semaines (septembre → Noël) | 2 × 16 semaines (septembre → juin) |
| Victoire | Les 16 contrôles réussis | Les contrôles réussis sur les **deux** semestres |
| Second semestre | — | Les mêmes règles qu'au premier semestre |
| Ce qui repart à zéro au second semestre | — | Le relevé des contrôles (la scolarité du dernier contrôle du S1 est gardée pour l'écran de fin), les absences, les imprévus déjà vus |
| Ce qui continue | — | Les stats, l'argent, les objets, le titre de séjour (renouvelé au S1) |

Le second semestre n'a pas de règle en plus (voir [Limites et pistes](#14-limites-et-pistes)).

---

## 5. Les choix du jour

### 5.1 Les catégories

Chaque choix appartient à une catégorie, écrite en couleur sur sa carte avec une icône :

| Catégorie | Couleur | Exemples |
|---|---|---|
| **Cours** | Bleu | Aller en cours |
| **Révisions** | Violet | Réviser, Réviser à la BU |
| **Travail** | Orange | Faire ton service, Livrer des repas |
| **Administratif** | Gris-bleu | Préparer ton dossier en ligne, Aller à la préfecture |
| **Loisirs** | Vert | Sortir avec des amis, Se détendre chez toi |
| **Repos** | Bleu-vert | Dormir tôt, Sécher pour dormir |
| **Famille** | Rose | Appeler ta famille, Aider à la maison |

### 5.2 La carte et la fenêtre de détail

Une **carte** montre la catégorie, le nom du choix et, en dessous, ce qu'il coûte ou rapporte (« −15 € », « +45 € ») ou l'objet qu'il demande.

Un clic sur la carte ouvre la **fenêtre de détail**. Rien n'est appliqué avant d'avoir cliqué sur « Valider ». La fenêtre affiche :

- la **description** du choix ;
- l'alerte **« Absence en cours »** si c'est un choix du matin qui n'est pas un cours (voir 5.3) ;
- **« Pourquoi : »**, une phrase qui explique les effets du choix pour ce personnage ;
- l'**objet** utilisé (gardé ou consommé), s'il y en a un ;
- le **porte-monnaie** avant → après ;
- toutes les **stats** : celles qui changent clignotent, avec leur valeur avant → après, et la scolarité (« 16,2 → 16,9 / 20 ») et le moral (« 27 / 100 ») recalculés.

![Fenêtre de détail : Antoine veut sécher pour dormir](images/window_secher_antoine.jpg)

### 5.3 Les absences

**Le matin, tout choix qui n'est pas « Aller en cours » est une absence**, même aller à la préfecture ou livrer des repas. Une absence fait perdre **0,04** d'assiduité, en plus des effets du choix. Le jeu compte aussi les cours séchés du semestre : ce compteur servait à la bourse CROUS, qu'aucun personnage n'a plus (voir 8.7).

Les choix des imprévus ne sont jamais des absences.

### 5.4 Les choix du matin

| Choix | Catégorie | Argent | Effets | Pour qui |
|---|---|---|---|---|
| **Aller en cours** | Cours | — | Connaissances +2, Assiduité +0,01, Sommeil −0,01 | Tout le monde (effets différents pour Diego, voir 5.7) |
| **Sécher pour dormir** | Repos | — | Sommeil +0,04 · **absence** | Tout le monde |
| **Réviser à la BU** | Révisions | — | Connaissances +1, Méthodologie +0,02 · **absence** | Tout le monde |
| **Aller à la préfecture** | Administratif | −75 € | Loisirs −1, Sommeil −0,01 · **absence** · renouvelle le titre de séjour | Moussa et Diego, une fois le dossier envoyé depuis au moins une semaine |
| **Livrer des repas** | Travail | +35 € | Sommeil −0,02, Loisirs −1 · **absence** | Tout le monde (3 fois par semaine au plus hors UE : Moussa, Diego) |

### 5.5 Les choix du soir

| Choix | Catégorie | Argent | Effets | Pour qui |
|---|---|---|---|---|
| **Réviser** | Révisions | — | Connaissances +2, Méthodologie +0,01, Loisirs −1 | Tout le monde (Diego : Loisirs −2) |
| **Sortir avec des amis** | Loisirs | −15 € | Vie sociale +3, Loisirs +2, Sommeil −0,03 | Tout le monde (Elena, Moussa, Diego et Linh : Vie sociale +4) |
| **Se détendre chez toi** | Loisirs | — | Loisirs +3 | Tout le monde |
| **Dormir tôt** | Repos | — | Sommeil +0,04 | Tout le monde |
| **Faire ton service** | Travail | +45 € | Sommeil −0,03, Loisirs −1 | Elena, Moussa (job fixe) ; Moussa 3 fois par semaine au plus |
| **Livrer des repas** | Travail | +35 € | Sommeil −0,02, Loisirs −1 | Antoine, Inès, Diego, Linh : pas le soir pour ceux qui ont un job fixe (Elena, Moussa, voir 8.2) ; 3 fois par semaine au plus pour Diego (hors UE) |
| **Préparer ton dossier en ligne** | Administratif | — | Loisirs −1 · envoie le dossier du titre de séjour | Diego (2 soirs, Loisirs −2 et Sommeil −0,01 chacun). Pour Moussa, ses parents envoient le dossier : la carte n'apparaît pas |
| **Appeler ta famille** | Famille | — | Vie sociale +2, Loisirs +1 | Elena, Moussa, Diego, Linh (Antoine et Inès ont « Aider à la maison », voir 5.7) |

### 5.6 Les choix indisponibles

Un choix impossible reste visible : sa carte est **grisée**, avec un tampon rouge **« Indisponible »** et la raison. On ne peut pas l'ouvrir. Le jeu vérifie dans cet ordre :

| Raison | Texte affiché | Exemple |
|---|---|---|
| La situation ne le permet pas | « Tu n'as pas de job fixe. » · « Réservé aux étudiants qui ont un titre de séjour. » · « Les citoyens de l'UE n'ont pas besoin de titre de séjour. » | « Faire ton service » pour Inès |
| La limite de travail est atteinte | « Limite d'heures de travail atteinte cette semaine (3 services). » | Moussa au 4ᵉ travail de la semaine |
| L'étape du titre de séjour n'est pas possible | « Envoie d'abord ton dossier en ligne (le soir). » · « Tes parents n'ont pas encore envoyé ton dossier en ligne. » · « Termine d'abord ton dossier en ligne (1/2 soirs). » · « Ton rendez-vous est la semaine prochaine. » · « Ton dossier est déjà envoyé. » · « Ton titre de séjour est déjà renouvelé. » | La préfecture le lundi matin |
| Il manque un objet | « Il te faut : Plaid (boutique). » | Un imprévu sans l'objet |
| Il manque de l'argent | « Pas assez d'argent : il te faut 75 €. » | La préfecture avec 60 € |

Deux cartes sont **cachées** au lieu d'être grisées : la livraison du soir pour Elena et Moussa, qui ont déjà leur service (voir 8.2), et le dossier en ligne pour Moussa, que ses parents envoient pour lui (voir 8.5).

### 5.7 Les variantes selon la situation

Un même choix peut changer de nom, de texte ou d'effets selon la situation du personnage. C'est ce qui rend chaque personnage différent au quotidien.

| Choix | Situation | Ce qui change | Personnages |
|---|---|---|---|
| Aller en cours | Apprend le français | « Suivre le cours prépare le contrôle du vendredi, mais le prof parle vite : en français, tu ne saisis pas encore tout. » **Connaissances +1** au lieu de +2 | Diego |
| Réviser | Apprend le français | « Tu relis tes cours avec un dictionnaire à côté. » Loisirs **−2** au lieu de −1 | Diego |
| Préparer ton dossier en ligne | Apprend le français | **Deux soirées** au lieu d'une ; Loisirs −2 et Sommeil −0,01 par soirée | Diego |
| Appeler ta famille | Vit chez ses parents | Devient **« Aider à la maison »** : « Courses, repas, ton petit frère à aller chercher… » Vie sociale +2, Loisirs **−1** | Antoine, Inès |
| Sortir avec des amis | Famille à l'étranger | « Loin de ta famille, tes amis d'ici comptent encore plus. » Vie sociale **+4** au lieu de +3 | Elena, Moussa, Diego, Linh |
| Livrer des repas | Paie son loyer | « Ton loyer, c'est toi qui le paies : chaque livraison compte. » | Diego, Linh |
| Livrer des repas | Vit chez ses parents | « Tu vis chez tes parents : cet argent est un plus, pas une obligation. » | Antoine, Inès |
| Livrer des repas | Famille d'accueil | « Tes parents ne paient qu'une partie de ta famille d'accueil : le reste, c'est toi qui le paies. » (le matin seulement) | Elena, Moussa |
| Faire ton service | Hors UE | « Hors UE : tes heures de travail sont limitées par la loi. » | Moussa |

Les fichiers des choix gardent aussi des variantes pour des situations qu'aucun personnage n'a plus (bourse CROUS, trajet long, loyer payé par les parents) : voir 8.7.

Quand plusieurs variantes pourraient s'appliquer, c'est la première de la liste du choix qui gagne.

![Fenêtre de détail : en cours, Diego ne gagne que +1 en connaissances](images/window_cours_diego.jpg)

![Fenêtre de détail : le dossier en ligne de Diego](images/window_dossier_diego.jpg)

![Fenêtre de détail : le service de Moussa](images/window_service_moussa.jpg)

![Fenêtre de détail : Elena livre des repas pour payer sa famille d'accueil](images/window_livrer_elena.jpg)

---

## 6. Les imprévus

### 6.1 Les règles

- Il y a **exactement 2 imprévus par semaine**, placés au hasard sur deux des dix moments (lundi matin → vendredi soir).
- L'imprévu arrive **avant** le choix du moment : on y répond, puis on fait quand même son choix habituel.
- Les imprévus sont **communs à tous les personnages** : ce sont des tracas du quotidien, sans date (facture en avance, objet cassé, rhume…). La personnalisation passe par les choix du jour.
- Chaque imprévu a **toujours 2 choix** :
  - **payer** (une facture, ou quelque chose qui n'est pas pour soi) **ou utiliser un objet** de la boutique, et tout va bien ;
  - **ne rien payer**, et perdre des stats.
- Payer est grisé s'il manque l'argent ; utiliser un objet est grisé si on ne l'a pas.
- Un imprévu ne décrit jamais une activité que le joueur pourrait ne jamais faire (« en plein cours »…), pour rester crédible quel que soit le style de jeu.
- Le jeu tire d'abord les imprévus **pas encore vus**. Avec 32 imprévus et 2 par semaine, on voit chaque imprévu **une fois par semestre**, dans un ordre différent à chaque partie.

![Un imprévu : Voisins bruyants](images/imprevu.jpg)

![Ne pas avoir l'objet : supporter le bruit](images/imprevu_window.jpg)

### 6.2 Les imprévus qui se paient (15)

Payer tous les imprévus de ce type coûterait **557 €** sur un semestre.

| Imprévu | Situation | Payer | Ne pas payer |
|---|---|---|---|
| Abonnement oublié | Un essai gratuit est devenu un abonnement payant | Payer et résilier : −15 € | Réclamer un remboursement : Loisirs −3 |
| Cagnotte d'anniversaire | Les amis font une cagnotte pour un ami commun | Participer : −10 € | Ne pas participer : Vie sociale −3 |
| Carte étudiante perdue | Plus d'accès à la BU ni au resto U | Payer une nouvelle carte : −10 € | Attendre qu'elle réapparaisse : Méthodologie −0,03, Loisirs −1 |
| Contrôle dans le tram | L'abonnement de transport a expiré | Payer l'amende : −50 € | Contester l'amende : Loisirs −3, Méthodologie −0,02 |
| Écran de téléphone cassé | L'écran se fissure en étoile | Payer la réparation : −90 € | Faire avec : Vie sociale −3, Méthodologie −0,02 |
| Évier bouché | L'eau ne s'écoule plus | Payer un plombier : −60 € | Le déboucher toi-même : Loisirs −4 |
| Facture plus tôt que prévu | Facture de téléphone avec du hors-forfait | Payer la facture : −35 € | Contester les frais : Loisirs −3, Sommeil −0,03 |
| Internet coupé | Le dépannage prend plusieurs jours | Payer des données en plus : −20 € | Attendre la réparation : Méthodologie −0,02, Loisirs −2 |
| Frais bancaires | Des frais pour une carte inutilisée | Payer les frais : −20 € | Réclamer à la banque : Loisirs −3 |
| Impression du dossier | Un dossier de 40 pages, imprimante de la fac en panne | Payer la reprographie : −12 € | Le rendre par mail : Méthodologie −0,03 |
| Livre rendu en retard | Amende de la BU | Payer l'amende : −15 € | Ignorer la relance : Méthodologie −0,03 |
| Mal de dos | La douleur ne passe pas | Payer un médecin : −30 € | Attendre : Sommeil −0,04, Méthodologie −0,02 |
| Ordinateur d'un ami | Un verre renversé sur son ordinateur | Payer sa réparation : −80 € | Ne rien proposer : Vie sociale −6 |
| Porte claquée | Les clés sont restées à l'intérieur | Payer un serrurier : −80 € | Attendre qu'on t'ouvre : Sommeil −0,04, Loisirs −2 |
| Rage de dent | Une douleur qui empêche de penser | Payer le dentiste : −30 € | Attendre que ça passe : Sommeil −0,05, Méthodologie −0,02 |

### 6.3 Les imprévus qui demandent un objet (17)

Certains objets sont **consommés** (une unité disparaît de l'inventaire), les autres sont **gardés**.

| Imprévu | Situation | Objet utile | Sans l'objet |
|---|---|---|---|
| Ami au moral bas | Un ami a besoin de se changer les idées | Ticket de cinéma (consommé) | Vie sociale −4 |
| Ampoule grillée | Plus d'ampoule de rechange | Lampe de bureau | Méthodologie −0,02, Sommeil −0,02 |
| Chargeur cassé | L'ordinateur ne charge plus | Tablette | Méthodologie −0,03, Loisirs −1 |
| Chauffage en panne | Une semaine de réparation | Plaid | Sommeil −0,04, Loisirs −2 |
| Chaussures trouées | L'eau rentre à chaque pas | Baskets de running | Sommeil −0,04, Loisirs −2 |
| Comptes du mois | Les comptes ne tombent pas juste | Calculatrice | Loisirs −3 |
| Coupure au doigt | Une coupure en cuisinant | Trousse à pharmacie | Méthodologie −0,03 |
| Coup de fatigue | Les yeux se ferment tout seuls | Cafetière | Méthodologie −0,03 |
| Cuisine sale | La vaisselle s'entasse | Produits ménagers (consommé) | Loisirs −3, Sommeil −0,02 |
| Frigo presque vide | Les courses ne sont pas avant plusieurs jours | Livre de recettes | Sommeil −0,03, Loisirs −2 |
| Grève des transports | Plus de bus ni de tram pour la semaine | Vélo | Vie sociale −3, Loisirs −1 |
| Gros rhume | Nez qui coule et mal à la tête | Trousse à pharmacie | Sommeil −0,04, Loisirs −2 |
| Livre introuvable | La BU n'a plus d'exemplaire | Livre | Connaissances −2 |
| Téléphone à plat | Le téléphone sert de réveil | Réveil | Sommeil −0,03, Loisirs −1 |
| Travaux à la BU | Des travaux bruyants | Casque audio | Méthodologie −0,03 |
| Virus sur l'ordinateur | L'ordinateur rame | Antivirus | Méthodologie −0,03, Loisirs −1 |
| Voisins bruyants | Du bruit tard tous les soirs | Bouchons d'oreilles (consommé) | Sommeil −0,06 |

---

## 7. Le week-end et la boutique

### 7.1 La chambre

Le week-end se passe dans la chambre du personnage. Le décor de la fenêtre suit la saison. On clique sur un objet de la pièce ; au survol, une carte montre ce qu'il fait.

![La chambre le week-end, avec la carte de « Réviser »](images/weekend_card.jpg)

| Objet | Action | Effets | Termine le week-end ? |
|---|---|---|---|
| Les livres | **Réviser** | Connaissances +2, Loisirs −2 | Oui |
| La veste | **Sortir** | Vie sociale +5, Loisirs +2, Sommeil −0,03 | Oui |
| Le lit | **Se reposer** | Sommeil +0,05, Loisirs +1 | Oui |
| L'ordinateur | **Boutique** | Ouvre la boutique | Non |
| Le tableau | **Mes résultats** | Ouvre la fenêtre des stats | Non |

La carte d'une activité montre aussi le **moral** et la **scolarité** de maintenant et du **lundi suivant**. Le moral passe en rouge s'il tombe sous 20, car la dépression se vérifie le lundi. La scolarité reste blanche, car le contrôle n'a lieu que le vendredi : le joueur a toute la semaine pour la remonter. Les valeurs du lundi comptent l'activité **et** la baisse de chaque semaine : les connaissances non révisées s'oublient, donc la scolarité peut baisser même après « Sortir ». La dernière semaine, la partie se termine juste après l'activité : la carte montre alors les valeurs après l'activité, sans baisse. Réviser le week-end rapporte moins qu'une révision du soir : il n'y a pas de bonus de méthodologie.

### 7.2 La boutique

![La boutique](images/shop.jpg)

- La boutique s'ouvre depuis l'**ordinateur** de la chambre, le week-end.
- Elle propose **6 objets tirés au hasard**, renouvelés chaque semaine parmi 27.
- Un objet acheté donne son **bonus de stats tout de suite et tant qu'on le garde**.
- On peut **revendre** un objet pour **65 %** de son prix ; son bonus disparaît.
- Chaque objet a un nombre maximum d'exemplaires (souvent 1).
- Un **abonnement** est prélevé en plus toutes les 4 semaines.
- Certains objets servent dans les imprévus (colonne « Imprévu »).

| Objet | Prix | Bonus | Max | Imprévu |
|---|---|---|---|---|
| Bouchons d'oreilles | 3 € | Sommeil +0,10 | 3 | Voisins bruyants (consommé) |
| Surligneur | 8 € | Méthodologie +0,05 | 3 | — |
| Produits ménagers | 10 € | Sommeil +0,05 | 3 | Cuisine sale (consommé) |
| Ticket de cinéma | 12 € | Loisirs +3, Vie sociale +3 | 3 | Ami au moral bas (consommé) |
| Réveil | 15 € | Assiduité +0,20, Sommeil −0,10 | 1 | Téléphone à plat |
| Ballon | 15 € | Loisirs +3 | 3 | — |
| Livre de recettes | 15 € | Vie sociale +2, Sommeil +0,05 | 1 | Frigo presque vide |
| Trousse à pharmacie | 15 € | Sommeil +0,10 | 1 | Coupure au doigt, Gros rhume |
| Livre | 20 € | Connaissances +3 | 3 | Livre introuvable |
| Assistant IA | 20 € + **20 € toutes les 4 semaines** | Connaissances +10, Méthodologie +0,15 | 1 | — |
| Plaid | 25 € | Sommeil +0,10 | 1 | Chauffage en panne |
| Calculatrice | 25 € | Connaissances +5 | 1 | Comptes du mois |
| Antivirus | 30 € | Méthodologie +0,05 | 1 | Virus sur l'ordinateur |
| Oreiller | 30 € | Sommeil +0,15 | 1 | — |
| Lampe de bureau | 35 € | Méthodologie +0,10, Sommeil −0,05 | 1 | Ampoule grillée |
| Cafetière | 60 € | Assiduité +0,10, Sommeil −0,10 | 1 | Coup de fatigue |
| Baskets de running | 60 € | Sommeil +0,05, Loisirs +2 | 1 | Chaussures trouées |
| Casque audio | 120 € | Méthodologie +0,10, Loisirs +4 | 1 | Travaux à la BU |
| Vélo | 150 € | Assiduité +0,15, Sommeil +0,05 | 1 | Grève des transports |
| Appareil photo | 150 € | Loisirs +6 | 1 | — |
| Guitare | 150 € | Loisirs +6, Vie sociale +2 | 1 | — |
| Trottinette | 200 € | Assiduité +0,15, Loisirs +2 | 1 | — |
| Tablette | 300 € | Connaissances +6 | 1 | Chargeur cassé |
| Console de jeu | 350 € | Loisirs +10, Assiduité −0,10 | 1 | — |
| Ordinateur | 500 € | Connaissances +4, Méthodologie +0,20 | 1 | — |
| Smartphone | 600 € | Vie sociale +8, Méthodologie −0,10 | 1 | — |
| Voiture | 34 600 € | Sommeil +0,20, Vie sociale +2 | 1 | — |

La boutique a un style à part (fond bleu) : elle n'a pas reçu le papier des autres écrans.

---

## 8. Les règles de situation

Ces règles viennent de la situation de chaque personnage (fichier `data/character/characterX.tres`). Elles sont rappelées dans le briefing, sur les cartes (« Pourquoi : … ») et dans l'étiquette de situation.

### 8.1 Le logement et ce qu'il coûte

Tout se paie et se reçoit **toutes les 4 semaines**, soit 4 fois par semestre (fin des semaines 4, 8, 12 et 16).

| Logement | Lignes du paiement | Total | Personnages |
|---|---|---|---|
| **Chez ses parents** | « Loyer (chez tes parents) » 0 € | **0 €** | Antoine, Inès |
| **Famille d'accueil** | « Famille d'accueil » −450 €, « Part payée par tes parents » +250 € | **−200 €** | Elena, Moussa |
| **Colocation** | « Loyer » −450 €, « Aide au logement (CAF) » +200 € | **−250 €** | Diego, Linh |

S'y ajoutent les **abonnements** de la boutique.

Le logement suit les trois profils : les natifs vivent chez leurs parents, les mobilités pré-bac arrivées mineures vivent en famille d'accueil, les mobilités post-bac paient une colocation.

### 8.2 Le job du soir et la limite de travail

- **Job fixe** (Elena, Moussa) : le choix « Faire ton service », le soir, rapporte **45 €**.
- **Livrer des repas** rapporte **35 €**. Le matin, c'est ouvert à tous, mais c'est une absence. Le soir, la livraison n'apparaît pas pour ceux qui ont un job fixe : Elena et Moussa ont déjà « Faire ton service », qui paie mieux (45 €) pour la même fatigue.
- **Hors UE** (Moussa, Diego) : **3 travaux par semaine au plus**, services et livraisons confondus. Au-delà, les cartes Travail sont grisées jusqu'à la semaine suivante.

### 8.3 L'aide au logement (Diego, Linh)

- **200 €** toutes les 4 semaines, sans condition. La ligne s'appelle « Aide au logement (CAF) ».
- Elle ne couvre pas tout le loyer de la colocation (450 €) : il reste **250 €** à trouver à chaque échéance.

### 8.4 La famille d'accueil (Elena, Moussa)

- La famille d'accueil coûte **450 €** toutes les 4 semaines. Les parents en paient **250 €** : il reste **200 €** pour le personnage.
- Les deux personnages ont un **job fixe le soir** pour payer le reste. La livraison du matin explique : « Tes parents ne paient qu'une partie de ta famille d'accueil : le reste, c'est toi qui le paies. »
- Elena et Moussa ont exactement la même situation d'argent : seule la **nationalité** les sépare (voir 8.5).

### 8.5 Le titre de séjour et l'OQTF (Moussa, Diego)

Les étudiants **hors Union européenne** doivent renouveler leur titre de séjour pendant le premier semestre, avant une **date limite** : fin de la **semaine 6** pour Diego, **10** pour Moussa.

| Étape | Quand | Coût | Détail |
|---|---|---|---|
| 1. **Préparer ton dossier en ligne** | Un soir | Loisirs −1 | Sur le site de l'ANEF. Diego, qui apprend le français, a besoin de **2 soirs**. Pour Moussa, **ses parents l'envoient** au début de la semaine 1 : la carte n'apparaît pas |
| 2. **Aller à la préfecture** | Un matin, **au moins une semaine après** l'envoi du dossier | **75 €** (timbre fiscal), Loisirs −1, Sommeil −0,01, et c'est une **absence** | Empreintes, photo, timbre fiscal |

Si le titre n'est pas renouvelé à la fin de la semaine limite, c'est la défaite **« OQTF »** (obligation de quitter le territoire français).

L'étiquette de situation suit le dossier : « Titre de séjour : fin sem. 10 » (vert, puis orange à 2 semaines de la limite, rouge « cette sem. »), et « À faire : dossier en ligne 1/2 » pour Diego, « dossier (tes parents) » pour Moussa avant l'envoi, puis « préfecture sem. 2 », « préfecture » et enfin « renouvelé ».

**Calendrier :**

| | Dossier en ligne | Préfecture |
|---|---|---|
| Diego (seul, 2 soirs) | Fini au plus tard en semaine 5 | Un matin, au plus tard en semaine 6 |
| Moussa (dossier fait par ses parents) | Envoyé par ses parents en semaine 1 | Un matin entre la semaine 2 et la semaine 10 |

Elena (venue d'Italie) et Linh (qui a grandi en Allemagne) sont **citoyennes de l'UE** : elles n'ont **pas de titre de séjour** à renouveler. Pour elles, les cartes du titre de séjour sont grisées avec « Les citoyens de l'UE n'ont pas besoin de titre de séjour. »

### 8.6 Les autres situations

| Situation | Effet dans le jeu | Personnages |
|---|---|---|
| **Apprend le français** | Le cours ne donne que +1 en connaissances (au lieu de +2) ; réviser coûte plus de loisirs ; le dossier en ligne prend 2 soirs | Diego |
| **Famille à l'étranger** | Sortir avec des amis rapporte plus de vie sociale : loin de la famille, les amis d'ici comptent plus | Elena, Moussa, Diego, Linh |
| **Job fixe** | « Faire ton service » le soir (45 €) ; pas de livraison le soir | Elena, Moussa |
| **Vit chez ses parents** | « Aider à la maison » remplace « Appeler ta famille » : on compte sur lui le soir | Antoine, Inès |

### 8.7 Les règles gardées dans le code, mais plus utilisées

Une version précédente des personnages utilisait d'autres situations. Leurs règles sont restées dans le code : il suffit de changer les valeurs d'un personnage (voir A.5) pour les rendre actives.

| Règle | Ce qu'elle fait | Où |
|---|---|---|
| **Bourse CROUS** (`_scholarship` = Bourse CROUS) | Suspendue jusqu'à la fin du semestre au 4ᵉ cours séché ; l'étiquette compte les absences | `game_manager.gd` (`CROUS_MAX_ABSENCES`) |
| **Bourse au mérite** (`_scholarship` = Bourse au mérite) | Réduite de moitié si la scolarité est sous 12/20 au contrôle de la semaine 8 | `game_manager.gd` (`MERIT_…`) |
| **Trajet long** (`_has_long_commute`) | Chaque cours coûte Sommeil −0,03 au lieu de −0,01 | variante de `aller_en_cours.tres` |
| **Loyer payé par les parents** (`_rent_payer` = Ses parents) | Le loyer part puis revient : le total est nul | `get_situation_lines()` |
| **Participation à la maison** (vit chez ses parents avec `_rent_amount` > 0) | Une somme à donner à la maison toutes les 4 semaines | `get_situation_lines()` |

---

## 9. La fin de la partie

L'écran de fin affiche **Victoire** (stylo vert) ou **Défaite** (stylo rouge), la raison, et un encadré : des félicitations, ou un **conseil pour la prochaine fois**.

| Fin | Quand | Texte | Conseil donné |
|---|---|---|---|
| **Victoire** | Tous les contrôles réussis jusqu'à la fin du semestre (ou des deux en mode année) | « Semestre validé : 13,2/20 de scolarité au dernier contrôle » (mode année : « Année validée · S1 : … · S2 : … ») | « Tu as su garder l'équilibre entre tes études, ton moral et ton budget… » |
| **Loyer** | L'argent ne couvre pas un paiement des 4 semaines | « Tu n'as pas pu payer ton loyer » | Garder de côté le montant de l'échéance, attention aux abonnements ; les petits boulots aident |
| **Dépression** | Le moral passe sous 20 | « Ta santé mentale a lâché » | Ne pas sacrifier ses nuits, garder du temps pour ses amis ; « dans la vraie vie, si ça ne va pas, parles-en à un proche ou au service de santé de ta fac » |
| **Échec scolaire** | Scolarité sous 10/20 au contrôle d'un vendredi | « Au contrôle de la semaine 4, ta scolarité était de 8,1/20 : il fallait au moins 10/20 » | La scolarité dépend des connaissances, multipliées par la méthodologie et l'assiduité ; on oublie chaque semaine une partie de ce qu'on a appris : aller en cours et réviser régulièrement la font remonter avant le contrôle |
| **OQTF** | Titre de séjour non renouvelé à la date limite | « Ton titre de séjour n'a pas été renouvelé à temps : tu as reçu une OQTF » | Les deux étapes (ANEF puis préfecture) ; dans la vraie vie, la demande se fait 2 à 4 mois avant la fin du titre, et le service international de la fac ou une association peuvent aider |

![Victoire](images/end_victoire.jpg)

![Défaite : loyer](images/end_loyer.jpg)

![Défaite : dépression](images/end_depression.jpg)

![Défaite : échec scolaire](images/end_echec_scolaire.jpg)

![Défaite : OQTF](images/end_oqtf.jpg)

---

## 10. Les six personnages

### 10.1 Vue d'ensemble

| | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| **Profil** | Natif | Natif | Mobilité pré-bac | Mobilité pré-bac | Mobilité post-bac | Mobilité post-bac |
| **Origine** | France | France (parents venus d'Algérie) | Italie, arrivée à 15 ans | Sénégal, arrivé à 14 ans | Colombie, après le bac | A grandi en Allemagne (famille d'origine vietnamienne), arrivée après le bac |
| **Nationalité (jeu)** | Française | Française | Citoyenne de l'UE | Hors UE | Hors UE | Citoyenne de l'UE |
| **Logement** | Chez ses parents, près de la fac | Chez ses parents | Famille d'accueil | Famille d'accueil | Colocation | Colocation |
| **Revenus** | — | — (1 500 € d'économies) | Job fixe le soir ; parents : 250 € | Job fixe le soir ; parents : 250 € | Aide au logement 200 € | Aide au logement 200 € |
| **Titre de séjour** | — | — | — (UE) | Fin semaine 10, dossier fait par ses parents | Fin semaine 6, à faire seul | — (UE) |
| **Point fort** | La scolarité | Le budget et le moral | Pas de démarche, pas de limite de travail | Ses parents font le dossier | — | Pas de démarche, pas de limite de travail |
| **Difficulté** | Peu d'argent de côté | — | Payer la famille d'accueil | Famille d'accueil + limite de travail + préfecture | Colocation, langue, titre de séjour urgent, limite de travail | Colocation sans job fixe, moral bas |

La difficulté monte avec le profil : les **natifs** sont les plus faciles, les **mobilités pré-bac** sont moyennes, les **mobilités post-bac** sont les plus dures. Dans chaque profil, le personnage **hors UE** a des contraintes en plus.

### 10.2 Antoine — natif, bon élève

![Briefing d'Antoine](images/briefing_1.jpg)

> « Antoine a grandi en France et vit chez ses parents, près de la fac. Son point fort : un très bon niveau scolaire. »

**Statut :** français, vit chez ses parents, pas de job fixe.

**Argent :** 300 € au départ. Toutes les 4 semaines : **0 €**. Il peut livrer des repas (35 €), le matin ou le soir.

**Ce qui le rend différent :**

- C'est le **meilleur élève** au départ : Connaissances 60, Méthodologie ×1,30 et Assiduité ×1,40, soit une scolarité de **16,2/20**.
- Un bon moral : Vie sociale 50, Loisirs 45, Sommeil ×1,00, soit **47,5**.
- **Peu d'argent de côté** : 300 €. Il n'a rien à payer, mais un imprévu à 80 € pèse vite. Quelques livraisons suffisent.
- **La famille compte sur lui** : « Appeler ta famille » devient « Aider à la maison ».

**Conseil de jeu :** aller en cours, garder du temps pour le moral, et livrer quelques repas si un imprévu vide le porte-monnaie.

### 10.3 Inès — native, un budget confortable

![Briefing d'Inès](images/briefing_2.jpg)

> « Inès est née en France, ses parents viennent d'Algérie. Elle vit chez eux et a mis de côté l'argent de ses jobs d'été : son point fort, c'est son budget. »

**Statut :** française, vit chez ses parents, pas de job fixe.

**Argent :** **1 500 €** au départ, le plus gros budget du jeu. Toutes les 4 semaines : **0 €**.

**Ce qui la rend différente :**

- **L'argent n'est pas un problème** : elle peut payer tous les imprévus et acheter à la boutique sans travailler.
- **Le meilleur moral** au départ : Vie sociale 60, Loisirs 45, Sommeil ×1,00, soit **52,5**.
- Une scolarité correcte : Connaissances 60, Méthodologie ×1,10 et Assiduité ×1,10, soit **13,2/20**. Il faut aller en cours pour la garder.
- **La famille compte sur elle** : « Aider à la maison » le soir.

**Conseil de jeu :** aller en cours et réviser régulièrement : l'argent n'est pas un souci, la scolarité oui.

### 10.4 Elena — mobilité pré-bac, citoyenne de l'UE

![Briefing d'Elena](images/briefing_3.jpg)

> « Elena est arrivée d'Italie à 15 ans pour finir le lycée en France. Elle vit dans une famille d'accueil, payée en partie par ses parents, et a un job fixe le soir. »

**Statut :** italienne, donc citoyenne de l'UE, famille d'accueil, job fixe le soir, famille en Italie.

**Argent :** 500 € au départ. Toutes les 4 semaines : famille d'accueil −450 €, part payée par ses parents +250 €, soit **−200 €**. Job 45 € par service, **sans limite**.

**Ce qui la rend différente :**

- **Elle doit travailler** : sans revenu, ses 500 € tiennent deux échéances, pas trois. Sur le semestre, il lui faut au moins 300 € de plus.
- **Aucune démarche** : citoyenne de l'UE, pas de titre de séjour, pas de limite de travail.
- Une scolarité de départ juste : Connaissances 55, Méthodologie ×1,00, Assiduité ×1,10, soit **11,6/20**. Moral **40,4**.
- **Loin de sa famille** : ses amis d'ici comptent plus (sortir rapporte Vie sociale +4).

**Conseil de jeu :** prendre 1 ou 2 services par semaine pour payer la famille d'accueil, sans sacrifier les cours.

### 10.5 Moussa — mobilité pré-bac, hors UE

![Briefing de Moussa](images/briefing_4.jpg)

> « Moussa est arrivé du Sénégal à 14 ans. Il vit dans une famille d'accueil et a un job fixe le soir. Hors UE, il renouvelle son titre de séjour, mais ses parents font le dossier. »

**Statut :** sénégalais, hors UE, famille d'accueil, job fixe le soir, famille au Sénégal.

**Argent :** 500 € au départ. Toutes les 4 semaines : **−200 €**, comme Elena. Job 45 € par service, **3 travaux par semaine au plus**. Préfecture : 75 €.

**Ce qui le rend différent :**

- **La même situation qu'Elena**, avec les mêmes stats de départ (scolarité 11,6/20, moral 40,4) : seule la nationalité change.
- **La limite de travail** (hors UE) l'empêche de rattraper un retard d'argent en une seule semaine.
- **Le titre de séjour** expire fin semaine 10. Ses parents envoient le dossier en ligne en semaine 1 : il doit aller à la préfecture un matin, entre la semaine 2 et la semaine 10 (75 €, et c'est une absence).

**Conseil de jeu :** aller à la préfecture tôt, garder 75 € pour le timbre fiscal, et travailler 2 soirs par semaine.

### 10.6 Diego — mobilité post-bac, hors UE, apprend le français

![Briefing de Diego](images/briefing_5.jpg)

> « Diego vient de Colombie et apprend encore le français. Il vit en colocation, avec l'aide au logement. Hors UE, il doit renouveler seul son titre de séjour. »

**Statut :** colombien, hors UE, colocation, pas de job fixe, famille en Colombie.

**Argent :** 700 € au départ. Toutes les 4 semaines : loyer −450 €, aide au logement +200 €, soit **−250 €**. Livraisons (35 €), 3 travaux par semaine au plus. Préfecture : 75 €.

**Ce qui le rend différent :**

- **Le personnage le plus difficile** : il cumule toutes les contraintes.
- **La langue** : le cours ne lui donne que +1 en connaissances au lieu de +2, et réviser lui coûte deux fois plus de loisirs. Sa scolarité de départ est la plus basse : Connaissances 52, Méthodologie ×1,00, Assiduité ×1,00, soit **10,4/20**.
- **Le titre de séjour le plus urgent, à faire seul** : fin **semaine 6**, et son dossier en ligne prend **deux soirs**.
- **L'argent** : 250 € à trouver à chaque échéance, sans job fixe, avec 3 livraisons par semaine au plus (105 €).
- **La solitude** : Vie sociale 25, moral **30,9** au départ.

**Conseil de jeu :** commencer le dossier dès la semaine 1, aller en cours tous les matins, et livrer 2 ou 3 repas par semaine.

### 10.7 Linh — mobilité post-bac, citoyenne de l'UE

![Briefing de Linh](images/briefing_6.jpg)

> « Linh a grandi en Allemagne, dans une famille d'origine vietnamienne. Arrivée en France après le bac, elle vit en colocation avec l'aide au logement. »

**Statut :** citoyenne de l'UE, colocation, pas de job fixe, famille en Allemagne.

**Argent :** 500 € au départ. Toutes les 4 semaines : **−250 €**, comme Diego. Livraisons (35 €), **sans limite**.

**Ce qui la rend différente :**

- **La même colocation que Diego**, avec moins d'argent au départ (500 €), mais sans titre de séjour ni limite de travail.
- **Elle doit beaucoup travailler** : sans job fixe, ses livraisons à 35 € sont sa seule ressource. C'est elle qui travaille le plus en simulation.
- **Le moral le plus bas** au départ : Vie sociale 25, Loisirs 35, soit **30,0**.
- Scolarité de départ : Connaissances 52, Méthodologie ×1,06, Assiduité ×1,04, soit **10,9/20**.

**Conseil de jeu :** livrer 2 ou 3 repas par semaine, sortir pour tenir le moral, et aller en cours tous les matins.

---

## 11. Les personnages comparés

### 11.1 Les stats de départ

| Stat | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Connaissances | **60** | **60** | 55 | 55 | 52 | 52 |
| Méthodologie | **×1,30** | ×1,10 | ×1,00 | ×1,00 | ×1,00 | ×1,06 |
| Assiduité | **×1,40** | ×1,10 | ×1,10 | ×1,10 | ×1,00 | ×1,04 |
| Vie sociale | 50 | **60** | 40 | 40 | 25 | 25 |
| Loisirs | 45 | 45 | 45 | 45 | 40 | 35 |
| Sommeil | ×1,00 | ×1,00 | ×0,95 | ×0,95 | ×0,95 | ×1,00 |
| **Moral de départ** | 47,5 | **52,5** | 40,4 | 40,4 | 30,9 | 30,0 |
| **Scolarité de départ** | **16,2** | 13,2 | 11,6 | 11,6 | 10,4 | 10,9 |

### 11.2 L'argent

| | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Argent de départ | 300 € | **1 500 €** | 500 € | 500 € | 700 € | 500 € |
| Logement (toutes les 4 sem.) | 0 € | 0 € | −450 € | −450 € | −450 € | −450 € |
| Aide | — | — | +250 € (parents) | +250 € (parents) | +200 € (CAF) | +200 € (CAF) |
| **Total toutes les 4 semaines** | **0 €** | **0 €** | **−200 €** | **−200 €** | **−250 €** | **−250 €** |
| Préfecture | — | — | — | −75 € | −75 € | — |
| Job fixe (soir) | — | — | 45 € | 45 € | — | — |
| Livraisons (35 €) | Oui | Oui | Le matin | Le matin | Oui | Oui |
| Limite de travail | Aucune | Aucune | Aucune | 3 / semaine | 3 / semaine | Aucune |

### 11.3 Ce qui arrive dans les mêmes situations

| Situation | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| **Ne jamais travailler ni rien acheter du semestre** | 300 € à la fin | 1 500 € à la fin | **Défaite « loyer »** en semaine 12 | **Défaite « loyer »** en semaine 12 (préfecture payée) | **Défaite « loyer »** en semaine 12 (préfecture payée) | **Défaite « loyer »** en semaine 12 |
| **Vouloir travailler 5 soirs dans la semaine** | 5 livraisons (175 €) | 5 livraisons (175 €) | 5 services (225 €) | **3 au plus** (135 €) | **3 au plus** (105 €) | 5 livraisons (175 €) |
| **Aller en cours** | Effets normaux | Effets normaux | Effets normaux | Effets normaux | Connaissances +1 au lieu de +2 (langue) | Effets normaux |
| **Réviser le soir** | Loisirs −1 | Loisirs −1 | Loisirs −1 | Loisirs −1 | **Loisirs −2** | Loisirs −1 |
| **Le soir « famille »** | Aider à la maison (VS +2, Lois. −1) | Aider à la maison (VS +2, Lois. −1) | Appeler ta famille (VS +2, Lois. +1) | Appeler ta famille | Appeler ta famille | Appeler ta famille |
| **Sortir avec des amis** | VS +3 | VS +3 | **VS +4** | **VS +4** | **VS +4** | **VS +4** |
| **Titre de séjour** | Pas concerné | Pas concernée | Pas concernée (UE) | Préfecture entre les semaines 2 et 10 (dossier fait par ses parents) | **2 soirs** de dossier + préfecture avant fin sem. 6 | Pas concernée (UE) |
| **Imprévu à 80 € (serrurier)** | Pèse lourd (300 € de départ) | Facile | Supportable | Supportable | Supportable au début | Pèse lourd |

### 11.4 Les choix disponibles

✅ disponible · ⛔ grisé (raison) · 🙈 caché · 🔁 variante propre au personnage

| Choix | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Aller en cours (matin) | ✅ | ✅ | ✅ | ✅ | 🔁 langue | ✅ |
| Sécher pour dormir (matin) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Réviser à la BU (matin) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Aller à la préfecture (matin) | ⛔ pas de titre | ⛔ pas de titre | ⛔ citoyenne de l'UE | ✅ à partir de la semaine 2 | ✅ après le dossier | ⛔ citoyenne de l'UE |
| Livrer des repas (matin et soir) | ✅ | ✅ | ✅ matin seulement | ✅ 3/sem., matin seulement | ✅ 3/sem. | ✅ |
| Réviser (soir) | ✅ | ✅ | ✅ | ✅ | 🔁 langue | ✅ |
| Sortir avec des amis (soir) | ✅ | ✅ | 🔁 famille au loin | 🔁 famille au loin | 🔁 famille au loin | 🔁 famille au loin |
| Se détendre chez toi (soir) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Dormir tôt (soir) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Faire ton service (soir) | ⛔ pas de job | ⛔ pas de job | ✅ | ✅ 3/sem. | ⛔ pas de job | ⛔ pas de job |
| Préparer ton dossier en ligne (soir) | ⛔ pas de titre | ⛔ pas de titre | ⛔ citoyenne de l'UE | 🙈 fait par ses parents | 🔁 2 soirs | ⛔ citoyenne de l'UE |
| Famille (soir) | 🔁 Aider à la maison | 🔁 Aider à la maison | Appeler ta famille | Appeler ta famille | Appeler ta famille | Appeler ta famille |
| **Cartes accessibles (matin + soir)** | 4 + 6 | 4 + 6 | 4 + 6 | 5 + 6 | 5 + 7 | 4 + 6 |

Le matin compte 5 cartes et le soir 8, sauf pour Elena (7 le soir, sans la livraison) et Moussa (6 le soir, sans la livraison ni le dossier).

### 11.5 Les difficultés de chacun

| | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Scolarité | Facile | Facile | Moyenne | Moyenne | **Difficile** | Moyenne |
| Moral | Facile | Facile | Moyen | Moyen | Fragile | **Fragile** |
| Argent | Juste au départ | Facile | Moyen | Moyen | **Difficile** | **Difficile** |
| Administratif | — | — | — | Facile (préfecture seulement) | **Urgent** | — |
| Principal piège | Un imprévu coûteux au début | Négliger les cours | Ne pas travailler assez | Oublier la préfecture | Commencer le dossier trop tard | Le moral, à force de livrer |

---

## 12. L'équilibrage

L'équilibre du jeu a été vérifié avec un **simulateur** qui joue des semestres entiers sans les écrans, avec les vraies règles du jeu (mêmes choix, mêmes imprévus, même ordre des vérifications). **20 parties** sont jouées par personnage et par style de joueur.

**Les trois styles de joueur simulés :**

| Style | Comment il joue |
|---|---|
| **Sérieux** | Va toujours en cours. Le soir, dans l'ordre : dossier du titre de séjour s'il reste 3 semaines ou moins, travail s'il manque d'argent pour la prochaine échéance (+120 € de marge), loisirs si le moral est sous 32, dormir tôt si le sommeil est sous ×0,85, dossier s'il n'est pas fait, puis révisions tant que la scolarité est sous 13/20. Va à la préfecture dès que possible. Utilise les objets ou paie les imprévus quand il peut |
| **Équilibré** | Comme le sérieux, mais révise seulement si la scolarité est sous 11/20, et sèche pour dormir quand le sommeil passe sous ×0,80 (si sa scolarité est d'au moins 12/20) |
| **Hasard** | Prend un choix disponible au hasard, matin et soir, et répond aux imprévus au hasard |

Le week-end, les styles sérieux et équilibré sortent si le moral est sous 35, se reposent si le sommeil est sous ×0,95, sinon révisent.

**Résultats (20 parties par case, avec les personnages de la version finale) :**

| Personnage | Sérieux | Équilibré | Hasard |
|---|---|---|---|
| Antoine | **100 %** de victoires · scolarité finale 14,8 | **100 %** · 13,5 | **0 %** (20 échecs scolaires, semaines 3 à 7) |
| Inès | **100 %** · 15,2 | **100 %** · 13,9 | **0 %** (20 échecs, semaines 3 à 7) |
| Elena | **100 %** · 13,4 | **100 %** · 12,9 | **0 %** (20 échecs, semaines 2 à 6) |
| Moussa | **100 %** · 13,5 | **100 %** · 12,8 | **0 %** (20 échecs, semaines 2 à 5) |
| Diego | **85 %** · 10,7 (3 défaites « loyer ») | **75 %** · 10,7 (5 défaites « loyer ») | **0 %** (20 échecs, semaines 1 à 3) |
| Linh | **100 %** · 12,9 | **100 %** · 12,3 | **0 %** (19 échecs, semaines 2 à 5, et 1 dépression) |

**Le détail des parties du joueur sérieux (moyennes sur 20 parties) :**

| | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Scolarité au dernier contrôle | 14,8 | **15,2** | 13,4 | 13,5 | **10,7** | 12,9 |
| Scolarité la plus basse à un contrôle | 14,2 | 14,9 | 12,9 | 12,8 | **10,3** | 12,6 |
| Argent à la fin | 123 € | **697 €** | 145 € | 136 € | **96 €** | 131 € |
| Moral le plus bas | 45 | 51 | 27 | 26 | 26 | **23** |
| Travaux par semaine | 1,0 | 0,0 | 1,6 | 1,7 | 2,2 | **2,6** |

**Ce que montrent ces résultats :**

- Un joueur qui joue sérieusement gagne avec presque tous les personnages : le jeu est **faisable**.
- Un joueur au hasard perd toujours, presque toujours par échec scolaire, entre la semaine 1 et la semaine 7 : le contrôle ne laisse rien au hasard, et sans cours ni révision les connaissances fondent. Les **choix comptent**.
- **La difficulté suit les profils**, comme voulu : les natifs gagnent sans jamais s'approcher des seuils (moral au plus bas vers 45-51), les mobilités pré-bac tiennent avec 1 à 2 services par semaine, les mobilités post-bac sont les plus dures.
- **Diego est le seul à perdre en jouant sérieusement** (3 parties sur 20 en jeu sérieux, 5 en jeu équilibré, par le loyer) : la colocation, la langue et la limite de travail se cumulent. Sa scolarité est aussi la plus juste (10,3/20 au plus bas, pour un seuil de 10).
- **Linh** gagne toujours, mais c'est elle qui travaille le plus (2,6 livraisons par semaine) et qui a le moral le plus bas (23, tout près du seuil de 20).
- **Elena et Moussa ont presque les mêmes résultats** : en simulation, la limite de travail de Moussa ne gêne pas (il travaille 1,7 fois par semaine, pour 3 permises). Sa différence avec Elena est le titre de séjour : 75 € et une matinée d'absence, sans danger réel puisque ses parents envoient le dossier.

**Les réglages successifs des personnages :**

| Date | Changement | Pourquoi |
|---|---|---|
| 12 décembre | Antoine : Loisirs 20 → 30, Sommeil ×0,80 → ×0,85 ; Diego : 1 200 € au départ et 250 € de virement | Antoine commençait à 2 points de la dépression ; Diego perdait 55 % des parties par le loyer |
| 16 décembre | Antoine : Sommeil ×0,85 → ×0,95 ; Moussa : participation à la maison 150 → 200 € ; Linh : bourse au mérite 420 → 350 € | Antoine perdait sa bourse CROUS en séchant pour dormir ; Moussa et Linh finissaient mieux que les natifs |
| 17 décembre | **Refonte des situations** : natifs chez leurs parents (Antoine fort à l'école, Inès 1 500 €) ; pré-bac en famille d'accueil (450 €, parents 250 €, job fixe) ; post-bac en colocation (450 €, aide au logement 200 €). Les parents de Moussa font son dossier ; Linh devient citoyenne de l'UE ; la bourse CROUS, la bourse au mérite et le trajet long ne sont plus utilisés. La variante « Appel vidéo avec ta famille » est supprimée : elle parlait de décalage horaire, ce qui ne collait pas à Elena (Italie) ni à Linh (Allemagne) | Simplifier les situations pour qu'elles se comprennent d'un coup d'œil, et faire suivre la difficulté aux profils : un natif ne doit pas être plus exposé qu'un personnage hors UE |

---

## 13. Les règles tirées du réel

Les règles inspirées de la réalité sont expliquées dans le code par un commentaire, qui donne ce que dit la réalité et sa source. Certaines valeurs sont des **choix de jeu** assumés (simplifiés pour rester jouables).

| Règle du jeu | Valeur dans le jeu | Ce que dit la réalité | Où |
|---|---|---|---|
| Limite de travail hors UE | 3 travaux par semaine | 964 heures par an (60 % de la durée légale), soit environ 20 h par semaine avec un titre de séjour étudiant | `game_manager.gd` |
| Bourse CROUS et assiduité (règle plus utilisée) | Suspendue au 4ᵉ cours séché | Le boursier doit être assidu aux cours et aux examens, sinon le versement peut être suspendu et le CROUS peut demander le remboursement. Le chiffre de 4 est un choix de jeu | `game_manager.gd` |
| Montant de la bourse CROUS (plus utilisée) | — | En 2025-2026, de 1 450 € à 6 300 € par an selon l'échelon, versés sur 10 mois | `character_data.gd` |
| Aide au logement en colocation | 200 € toutes les 4 semaines (Diego, Linh) | L'APL de la CAF d'un étudiant en colocation est souvent de 100 à 200 € par mois : 200 € est en haut de la fourchette | `character_data.gd` |
| Bourse au mérite (règle plus utilisée) | 12/20 de scolarité au contrôle de la semaine 8, sinon −50 % | Les bourses d'excellence (gouvernement du pays d'origine, universités) demandent souvent une moyenne minimale. Le seuil et la baisse sont des choix de jeu | `game_manager.gd` |
| Validation du semestre | 10/20 de scolarité à chaque contrôle | À l'université, un semestre se valide avec 10/20 de moyenne, avec compensation entre les matières. Le jeu simplifie : un contrôle par semaine, sans compensation | `friday_test.gd` |
| Délai avant la préfecture | 1 semaine après le dossier | Le délai pour obtenir un rendez-vous après le dépôt sur l'ANEF varie selon les préfectures | `game_manager.gd` |
| Prix du renouvellement | 75 € | 50 € de taxe + 25 € de droit de timbre pour un titre de séjour étudiant | `game_manager.gd` |
| Quand renouveler | Avant la semaine limite | La demande se fait sur l'ANEF, entre 4 et 2 mois avant la fin du titre de séjour | `end_game.gd` |
| Citoyens de l'UE | Pas de titre de séjour | Depuis la loi du 26 novembre 2003, les citoyens de l'UE, de l'EEE et de la Suisse n'ont pas besoin de titre de séjour (directive 2004/38/CE, CESEDA articles L.233-1 et suivants) | `situation.gd` |

---

## 14. Limites et pistes

- **Mode année** : le second semestre a les mêmes règles que le premier. On pourrait y ajouter un deuxième titre de séjour, de nouveaux décors ou d'autres règles.
- **Événements propres aux personnages** : les 24 anciens événements personnalisés ont été supprimés pendant la refonte. Leurs idées (bourse en retard, garant, chute du peso, cours trop rapide…) sont en partie devenues des règles. Les fichiers restent dans l'historique git.
- **Elena et Moussa** ont presque les mêmes résultats en simulation : la limite de travail ne gêne pas Moussa (voir 12). Un second titre de séjour ou une limite plus basse creuseraient l'écart.
- **Règles plus utilisées** : la bourse CROUS, la bourse au mérite et le trajet long restent dans le code (voir 8.7). On pourrait les supprimer, ou les réutiliser pour de nouveaux personnages.
- **Boutique** : elle garde un style à part, différent du papier des autres écrans.
- **« Semaine sans loisirs »** : une idée non retenue, car le week-end devait rester inchangé.

---

## Annexe A — Documentation technique

### A.1 Le projet

- Moteur : **Godot 4.7**, langage **GDScript**.
- Le projet Godot est dans le dossier `game/`.
- Le jeu exporté (Windows et Linux) et les installateurs sont produits dans `build/`, ignoré par git (voir A.11).
- Conventions de nommage : voir `docs/naming_rules.md` (`snake_case` pour les variables et fonctions, `PascalCase` pour les classes, `SCREAMING_SNAKE_CASE` pour les constantes, `is_` / `has_` / `can_` pour les booléens). Nous suivons la règle de `naming_rules.md` pour les attributs comme pour les méthodes. Une méthode est publique si un autre script l'appelle, privée (`_nom()`) sinon ; les fonctions branchées sur un signal sont privées (`_on_back_pressed()`). Un attribut est **privé** (`_nom`) quand seul son propre script s'en sert : les nœuds et l'état interne d'un écran, et les champs des données fixes (`.tres`), lus par des getters sans setter car ces données sont partagées et en lecture seule. Il est **public** quand d'autres scripts en ont besoin : l'état de la partie dans `GameManager`, les réglages des autoloads modifiés par l'écran des paramètres, et les `@export` des composants d'interface, réglés dans l'inspecteur par chaque scène qui les utilise. Les commentaires du code sont en anglais simple ; les textes du jeu sont en français.

### A.2 Où sont les règles

| Fichier | Contenu |
|---|---|
| `core/autoload/game_manager.gd` | **Le cœur du jeu** (autoload `GameManager`) : toutes les constantes de règles, l'état de la partie, le déroulé des semaines, les paiements, le titre de séjour, l'usure, les défaites. Les dossiers de `data/` ne sont lus qu'une fois : `_load_resources` garde leurs ressources dans un cache (`resource_cache`) |
| `models/friday_test.gd` | Le calcul de la scolarité (sur 20) et la règle du contrôle (au moins 10/20 pour le réussir) |
| `models/situation.gd` | Les situations (`Situation.Type`) qui débloquent ou modifient les choix, et les raisons affichées sur les cartes grisées |
| `models/choice.gd` | Un choix : texte, effets, catégorie, moments, conditions, situations qui le retirent du soir, variantes, étape du titre de séjour, raison d'indisponibilité |
| `models/choice_variant.gd` | Une variante d'un choix pour une situation donnée |
| `models/choice_category.gd` | Les 7 catégories : nom, couleur, icône |
| `models/event.gd` | Un imprévu : titre, description, deux choix |
| `models/item/item.gd` | Un objet de la boutique |
| `models/stat/stat_type.gd`, `stat_modifier.gd` | Les 6 stats et les modificateurs (points ou multiplicateur) |
| `data/character/characterX.tres` | Les six personnages (stats, situation, argent) |
| `data/choice/*.tres` | Les 12 choix du jour |
| `data/event/*.tres` | Les 32 imprévus |
| `data/item/*.tres` | Les 27 objets |

### A.3 Les écrans

| Écran | Scène | Script |
|---|---|---|
| Menu principal | `ui/main/main_menu.tscn` | `main_menu.gd` |
| Choix du mode | `ui/main/mode_select.tscn` | `mode_select.gd` |
| Choix du personnage | `ui/character/character_select.tscn` | `character_select.gd` |
| Briefing | `ui/briefing/briefing.tscn` | `briefing.gd` |
| Jours de la semaine (choix et imprévus) | `ui/event/event.tscn` | `event_ui.gd`, `choice_ui.gd` (cartes) |
| Contrôle du vendredi | `ui/test/friday_test.tscn` | `friday_test_ui.gd` |
| Week-end | `ui/weekend/weekend.tscn` | `weekend.gd`, `room_hotspot.gd` |
| Boutique | `ui/shop/shop.tscn` | `shop.gd` |
| Fin de partie | `ui/end/end_game.tscn` | `end_game.gd` |
| Éléments communs | `ui/common/` | `money_tag.gd`, `situation_tag.gd`, `scores_panel.gd`, `scores_button.gd`, `week_frieze.gd`, `screen_intro.gd`, `season_background.gd` |

### A.4 Les constantes de règles (`game_manager.gd`)

| Constante | Valeur | Rôle |
|---|---|---|
| `SEMESTER_DURATION_WEEKS` | 16 | Semaines par semestre |
| `SEMESTERS_PER_YEAR` | 2 | Semestres du mode année |
| `IMPREVUS_PER_WEEK` | 2 | Imprévus par semaine |
| `MAX_WORK_SLOTS_PER_WEEK` | 3 | Travaux par semaine hors UE |
| `RENT_FREQUENCY_WEEKS` | 4 | Fréquence des paiements |
| `CROUS_MAX_ABSENCES` | 4 | Cours séchés avant la suspension de la bourse CROUS (plus utilisée) |
| `MERIT_REVIEW_WEEK` / `MERIT_MIN_SCORE` / `MERIT_REDUCED_RATE` | 8 / 12,0 / 0,5 | Contrôle de la bourse au mérite (plus utilisée) |
| `PERMIT_FILE_EVENINGS` / `..._LEARNING_FRENCH` | 1 / 2 | Soirs pour le dossier en ligne |
| `PERMIT_APPOINTMENT_DELAY_WEEKS` | 1 | Semaines entre le dossier et la préfecture |
| `DEPRESSION_THRESHOLD` | 20 | Seuil du moral |
| `TEST_DAY` | 4 (vendredi) | Jour du contrôle |
| `WEEKLY_STAT_DECAY` | 0,5 | Perte hebdomadaire de vie sociale et loisirs |
| `KNOWLEDGE_BASE` / `KNOWLEDGE_FORGET_RATE` | 40 / 0,5 | Oubli des connaissances |
| `HABIT_NORMAL` / `HABIT_RETURN_RATE` | 1,0 / 0,25 | Retour de la méthodologie et de l'assiduité |
| `ABSENCE_ATTENDANCE_LOSS` | −0,04 | Assiduité perdue par absence |
| `SHOP_ITEMS_PER_WEEK` | 6 | Objets en boutique |

Dans `models/friday_test.gd` : `KNOWLEDGE_PER_POINT` = 5 (connaissances pour un point de scolarité), `PASS_SCORE` = 10 (scolarité pour réussir le contrôle), `MAX_SCORE` = 20.

### A.5 Modifier un personnage

Ouvrir `data/character/characterX.tres` dans l'inspecteur de Godot :

- **Stats** : `_knowledge`, `_social_life`, `_hobby` (0 à 100) ; `_methodology`, `_attendance`, `_sleep` (×0,5 à ×2).
- **Situation** : `_mobility` (profil), `_nationality` (Française, Citoyen de l'UE, Hors UE), `_rent_payer` (lui-même, ses parents, vit chez ses parents, famille d'accueil), `_has_job`, `_scholarship` (aucune, CROUS, mérite, aide au logement), `_is_learning_french`, `_is_family_abroad`, `_has_long_commute`, `_residence_permit_week` (0 = pas de titre de séjour), `_permit_file_by_parents_week` (semaine où les parents envoient le dossier en ligne, 0 = le personnage le fait seul).
- **Money** : `_starting_money`, `_rent_amount` (loyer ou famille d'accueil), `_scholarship_amount` (bourse ou aide au logement), `_family_support` (virement des parents, ou leur part de la famille d'accueil).

Le briefing, l'étiquette du porte-monnaie, l'étiquette de situation et les règles se mettent à jour seuls à partir de ces valeurs. Dans le code, ces champs sont privés : on les lit avec leurs getters (`get_rent_amount()`, `has_job()`…), comme pour les autres données fixes (voir les conventions en A.1).

### A.6 Ajouter un choix du jour

1. Créer une ressource `Choice` dans `data/choice/` (tous les fichiers `.tres` du dossier sont chargés automatiquement).
2. Remplir : `_name`, `_description`, `_money_impact` (négatif = coût), `_stats_modifiers`, `_image`.
3. Groupe « Choix du jour » :
   - `_category` : la catégorie ;
   - `_moments` : Matin, Soir, ou les deux ;
   - `_order` : la place de la carte (plus petit = plus à gauche) ;
   - `_conditions` : les situations nécessaires (toutes doivent être vraies) ;
   - `_evening_hidden_conditions` : les situations qui retirent le choix du soir (une seule suffit), comme la livraison pour un job fixe ;
   - `_explanation` : la phrase « Pourquoi : » ;
   - `_variants` : les versions pour certaines situations (une `ChoiceVariant` par situation ; `_has_own_effects` à vrai pour remplacer l'argent et les stats) ;
   - `_permit_step` : seulement pour les deux étapes du titre de séjour.
4. Pour une nouvelle situation : l'ajouter à `Situation.Type`, à `Situation.is_met()` et, si besoin, à `Situation.get_missing_reason()`.

### A.7 Ajouter un imprévu

1. Créer une ressource `Event` dans `data/event/` (chargée automatiquement).
2. `_title`, `_description`, et **deux** `Choice` intégrés dans `_choices` :
   - le premier : payer (`_money_impact` négatif) **ou** utiliser un objet (`_required_item`, et `_is_item_used_up` si l'objet est consommé) ;
   - le second : la perte de stats.
3. Laisser `_category` à NONE et `_moments` à 0.
4. Respecter les règles des imprévus (section 6.1) : pas d'achat que la boutique vend, rien qui suppose que le joueur est en cours.

### A.8 Ajouter un objet

Créer une ressource `Item` dans `data/item/` : `_name`, `_price`, `_monthly_price` (abonnement), `_texture`, `_stat_modifiers`, `_max_owned`, `_can_be_used_in_events`.

### A.9 Tester

Avec l'exécutable de Godot 4.7 (adapter le chemin) :

```bash
# Importer le projet et vérifier qu'il n'y a pas d'erreur
Godot_v4.7.2-stable_win64.exe --headless --path game --import

# Lancer une scène seule quelques secondes, sans fenêtre, pour voir les erreurs
Godot_v4.7.2-stable_win64.exe --headless --path game res://ui/event/event.tscn --quit-after 300
```

Les écrans du jour, du contrôle et du week-end peuvent être lancés seuls dans l'éditeur (F6) : sans partie en cours, ils créent une partie de test avec Antoine.

Pour un contrôle rapide de l'équilibrage, la partie 12 décrit le simulateur utilisé : il joue des semestres entiers avec les fonctions de `GameManager`, sans les écrans.

### A.10 Régénérer le PDF de cette documentation

Le PDF est produit à partir de ce fichier Markdown avec Python 3 et Google Chrome ou Microsoft Edge :

```bash
python docs/build_pdf.py
```

### A.11 Exporter le jeu et créer les installateurs

1. Dans Godot : **Projet > Exporter**. Le préréglage **Windows Desktop** écrit `build/windows/CramptoGame.exe`, le préréglage **Linux** écrit `build/linux/CramptoGame.x86_64`. Les deux intègrent le fichier `.pck` : le jeu tient en un seul fichier.
2. **Windows** : ouvrir `installer/CramptoGame.iss` dans Inno Setup et compiler (Ctrl+F9). L'installateur est écrit dans `build/installer/CramptoGame_Setup_1.0.0.exe`. Il installe le jeu, crée les raccourcis et un désinstallateur.
3. **Linux** (Debian, Ubuntu…) : lancer `bash installer/CramptoGame_deb.sh`, qui a besoin de `dpkg-deb` et `fakeroot`. Le paquet est écrit dans `build/installer/cramptogame_1.0.0_amd64.deb` ; il s'installe avec `sudo apt install ./build/installer/cramptogame_1.0.0_amd64.deb`.
4. Pour une nouvelle version : changer le numéro dans `CramptoGame.iss`, dans `CramptoGame_deb.sh` et dans les préréglages d'export de Godot. Ne jamais changer l'`AppId` de `CramptoGame.iss` : c'est lui qui permet de mettre à jour une installation.

Le dossier `build/` n'est pas suivi par git : les installateurs se partagent par une version (« Release ») GitLab.

---

## Annexe B — Glossaire

| Terme | Signification |
|---|---|
| **ANEF** | Administration numérique pour les étrangers en France : le site où l'on dépose sa demande de titre de séjour |
| **BU** | Bibliothèque universitaire |
| **Aide au logement (APL)** | Aide de la CAF qui paie une partie du loyer, selon les revenus. Dans le jeu : 200 € toutes les 4 semaines pour Diego et Linh |
| **CAF** | Caisse d'allocations familiales : elle verse les aides au logement |
| **Colocation** | Logement partagé avec d'autres personnes, chacun payant sa part du loyer |
| **Famille d'accueil** | Famille qui loge un jeune et s'occupe de lui, contre une participation aux frais. Dans le jeu : Elena et Moussa, arrivés mineurs en France |
| **CROUS** | Centre régional des œuvres universitaires et scolaires : il gère les bourses sur critères sociaux et les résidences étudiantes |
| **Bourse sur critères sociaux (CROUS)** | Aide versée selon les revenus de la famille, avec une obligation d'assiduité |
| **Bourse au mérite / d'excellence** | Aide versée à un étudiant pour ses résultats, souvent avec une moyenne minimale à tenir |
| **Citoyen de l'UE** | Ressortissant d'un pays de l'Union européenne : libre de vivre et d'étudier en France sans titre de séjour |
| **Hors UE** | Étudiant d'un pays hors de l'Union européenne : il lui faut un titre de séjour, et ses heures de travail sont limitées |
| **Mobilité pré-bac / post-bac** | Arrivé en France avant / après avoir passé le baccalauréat |
| **OQTF** | Obligation de quitter le territoire français : décision de la préfecture quand une personne n'a plus de droit au séjour |
| **Préfecture** | Administration de l'État dans le département ; c'est là qu'on renouvelle son titre de séjour |
| **Timbre fiscal** | Taxe payée pour une démarche administrative, ici le renouvellement du titre de séjour |
| **Titre de séjour** | Document qui autorise un étranger hors UE à vivre en France pour une durée donnée |
| **Imprévu** | Tracas du quotidien qui arrive deux fois par semaine dans le jeu |
| **Moral** | Score du jeu sur 100 : moyenne de la vie sociale et des loisirs, multipliée par le sommeil |
| **Scolarité** | Score du jeu sur 20 : les connaissances, multipliées par la moyenne de la méthodologie et de l'assiduité, divisées par 5. Il faut au moins 10/20 à chaque contrôle du vendredi |
