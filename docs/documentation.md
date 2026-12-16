# CramptoGame — Documentation du jeu

> **À qui s'adresse ce document ?** À toute l'équipe, pour comprendre le jeu tel qu'il est après la refonte de décembre 2026 (branche `Rework`) : son but, ses règles, le déroulé d'une partie, les six personnages et ce qui les distingue. Une annexe technique explique où se trouvent les règles dans le code et comment les modifier.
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
13. [Les règles tirées du réel (« TODO à vérifier »)](#13-les-règles-tirées-du-réel-todo-à-vérifier)
14. [Points ouverts](#14-points-ouverts)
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
| **Titre de séjour** (3 personnages) | Renouveler son titre de séjour avant la date limite | Défaite « OQTF » |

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
| Des personnages qui diffèrent surtout par leurs stats | Des personnages qui diffèrent par leur **situation** : loyer, bourse, job, titre de séjour, trajet, langue |
| Des événements propres à chaque personnage | **32 imprévus** communs, tirés au hasard (2 par semaine) ; la personnalisation passe par les choix du jour |
| Un mode infini | Un **mode année** (deux semestres à la suite) |
| — | Les règles tirées du réel sont signalées dans le code par **`TODO à vérifier`** |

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

Le **choix du personnage** : les six vignettes sont en bas, groupées par profil de mobilité. Le personnage sélectionné apparaît en grand, avec son nom, son profil, sa description et ses statistiques de départ.

![Briefing de Moussa](images/briefing_4.jpg)

Le **briefing « Avant de commencer »** résume en quatre pages ce qu'il faut savoir avant de jouer :

- **Scolarité** : les stats qui forment la scolarité, et la règle du contrôle : « Chaque vendredi, le contrôle vérifie ta scolarité : si elle est sous le trait, la partie s'arrête. Tu as toute la semaine pour la faire remonter. »
- **Moral** : les stats qui forment le moral, et le trait à ne pas franchir.
- **Ta situation** : l'argent de départ, un tableau de ce qui part et arrive **toutes les 4 semaines** (loyer, bourse, virement des parents) avec le total, puis les règles propres au personnage (job, limite de travail, bourse, titre de séjour, trajet, langue).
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

**Exemple** (Moussa au départ) : Connaissances 55. Méthodologie ×1,00 et Assiduité ×1,20 donnent un travail de ×1,10. Sa scolarité vaut 55 × 1,10 ÷ 5 = **12,1/20**.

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

**Exemple** (Antoine au départ) : Vie sociale 35 et Loisirs 30 donnent 32,5. Avec un sommeil de ×0,95, le moral vaut 30,9 : Antoine commence assez près du seuil.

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

Les connaissances de départ (50 à 60) fondent donc vite si on ne travaille pas : en quelques semaines sans cours, la scolarité passe sous 10.

### 3.5 L'argent

L'argent sert à payer les sorties, certains imprévus, le rendez-vous à la préfecture et les achats de la boutique. Surtout, **toutes les 4 semaines** (à la fin des semaines 4, 8, 12 et 16), le jeu fait les comptes :

- on paie le **loyer** (ou la participation à la maison) et les **abonnements** de la boutique ;
- on reçoit la **bourse** et le **virement des parents**, s'il y en a.

Si l'argent ne suffit pas pour ce paiement, c'est la défaite **« loyer »**.

![Étiquette du porte-monnaie et sa bulle](images/tooltip_money_antoine.jpg)

En haut à droite de l'écran, l'**étiquette du porte-monnaie** montre :

- l'argent actuel, en **vert** s'il couvre au moins deux échéances, en **orange** s'il en couvre une, en **rouge** en dessous (toujours vert quand le total des 4 semaines est positif) ;
- la ligne **« Par mois »** : le total de ce qui part et arrive toutes les 4 semaines ;
- au survol, une bulle qui détaille chaque ligne et dit quand tombe le prochain paiement.

Sous le porte-monnaie, l'**étiquette de situation** n'apparaît que pour les personnages concernés : date limite du titre de séjour et prochaine étape à faire, état de la bourse (absences comptées ou scolarité exigée). Au survol, elle détaille les règles.

![Étiquette de situation d'Antoine (bourse CROUS)](images/tooltip_situation_antoine.jpg)

![Étiquette de situation de Linh (titre de séjour et bourse au mérite)](images/tooltip_situation_linh.jpg)

---

## 4. Le déroulé d'une partie

### 4.1 Un semestre

Un semestre dure **16 semaines**. Le décor change avec les saisons : rentrée de septembre, automne, pluie, nuit d'Halloween, brouillard de novembre, premières neiges et nuit de Noël au premier semestre ; hiver, dégel, printemps, arc-en-ciel, été et lucioles au second.

```
Semaine :  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16
Contrôle : x  x  x  x  x  x  x  x  x  x  x  x  x  x  x  x  scolarité ≥ 10/20, sinon échec scolaire
Paiement :          €           €           €           €
Bourse au mérite (Linh) :       ▲ scolarité ≥ 12/20 au contrôle
Titre de séjour :   Diego ▲    Moussa ▲   Linh ▲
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
2. **Bourse au mérite** (fin de la semaine 8) : si la scolarité était sous 12/20 au contrôle de la semaine 8, la bourse est réduite de moitié pour la suite du semestre.
3. **Titre de séjour** : si la date limite est atteinte et que le titre n'est pas renouvelé → défaite **« OQTF »**.
4. **Fin du semestre** (semaine 16) : tous les contrôles ont été réussis, donc **victoire** (ou passage au second semestre en mode année).
5. **Usure de la semaine** (voir 3.4), puis vérification du **moral**.
6. Nouvelle semaine : la boutique change ses objets, les deux moments d'imprévu sont tirés au hasard.

### 4.4 Mode semestre et mode année

| | Mode semestre | Mode année |
|---|---|---|
| Durée | 16 semaines (septembre → Noël) | 2 × 16 semaines (septembre → juin) |
| Victoire | Les 16 contrôles réussis | Les contrôles réussis sur les **deux** semestres |
| Second semestre | — | Les mêmes règles qu'au premier semestre |
| Ce qui repart à zéro au second semestre | — | Le relevé des contrôles (la scolarité du dernier contrôle du S1 est gardée pour l'écran de fin), les absences, les imprévus déjà vus, l'état des bourses |
| Ce qui continue | — | Les stats, l'argent, les objets, le titre de séjour (renouvelé au S1) |

Les détails du mode année restent à décider (voir [Points ouverts](#14-points-ouverts)).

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
| **Famille** | Rose | Appeler ta famille, Aider à la maison, Appel vidéo |

### 5.2 La carte et la fenêtre de détail

Une **carte** montre la catégorie, le nom du choix et, en dessous, ce qu'il coûte ou rapporte (« −15 € », « +45 € ») ou l'objet qu'il demande.

Un clic sur la carte ouvre la **fenêtre de détail**. Rien n'est appliqué avant d'avoir cliqué sur « Valider ». La fenêtre affiche :

- la **description** du choix ;
- l'alerte **« Absence en cours »** si c'est un choix du matin qui n'est pas un cours (voir 5.3), avec le décompte des absences pour la bourse CROUS ;
- **« Pourquoi : »**, une phrase qui explique les effets du choix pour ce personnage ;
- l'**objet** utilisé (gardé ou consommé), s'il y en a un ;
- le **porte-monnaie** avant → après ;
- toutes les **stats** : celles qui changent clignotent, avec leur valeur avant → après, et la scolarité (« 16,2 → 16,9 / 20 ») et le moral (« 27 / 100 ») recalculés.

![Fenêtre de détail : Antoine veut sécher pour dormir](images/window_secher_antoine.jpg)

### 5.3 Les absences

**Le matin, tout choix qui n'est pas « Aller en cours » est une absence**, même aller à la préfecture ou livrer des repas. Une absence :

- fait perdre **0,04** d'assiduité, en plus des effets du choix ;
- compte dans les **cours séchés du semestre**, ce qui compte pour la bourse CROUS d'Antoine (voir 8.3).

Les choix des imprévus ne sont jamais des absences.

### 5.4 Les choix du matin

| Choix | Catégorie | Argent | Effets | Pour qui |
|---|---|---|---|---|
| **Aller en cours** | Cours | — | Connaissances +2, Assiduité +0,01, Sommeil −0,01 | Tout le monde (effets différents pour Inès et Diego, voir 5.7) |
| **Sécher pour dormir** | Repos | — | Sommeil +0,04 · **absence** | Tout le monde |
| **Réviser à la BU** | Révisions | — | Connaissances +1, Méthodologie +0,02 · **absence** | Tout le monde |
| **Aller à la préfecture** | Administratif | −75 € | Loisirs −1, Sommeil −0,01 · **absence** · renouvelle le titre de séjour | Moussa, Diego, Linh, une fois le dossier envoyé depuis au moins une semaine |
| **Livrer des repas** | Travail | +35 € | Sommeil −0,02, Loisirs −1 · **absence** | Tout le monde (3 fois par semaine au plus hors UE) |

### 5.5 Les choix du soir

| Choix | Catégorie | Argent | Effets | Pour qui |
|---|---|---|---|---|
| **Réviser** | Révisions | — | Connaissances +2, Méthodologie +0,01, Loisirs −1 | Tout le monde (Diego : Loisirs −2) |
| **Sortir avec des amis** | Loisirs | −15 € | Vie sociale +3, Loisirs +2, Sommeil −0,03 | Tout le monde (Diego et Linh : Vie sociale +4) |
| **Se détendre chez toi** | Loisirs | — | Loisirs +3 | Tout le monde |
| **Dormir tôt** | Repos | — | Sommeil +0,04 | Tout le monde |
| **Faire ton service** | Travail | +45 € | Sommeil −0,03, Loisirs −1 | Antoine, Moussa (job fixe) ; Moussa 3 fois par semaine au plus |
| **Livrer des repas** | Travail | +35 € | Sommeil −0,02, Loisirs −1 | Inès, Elena, Diego, Linh : pas le soir pour ceux qui ont un job fixe (Antoine, Moussa, voir 8.2) ; 3 fois par semaine au plus hors UE |
| **Préparer ton dossier en ligne** | Administratif | — | Loisirs −1 · envoie le dossier du titre de séjour | Moussa, Linh (1 soir) ; Diego (2 soirs, Loisirs −2 et Sommeil −0,01 chacun) |
| **Appeler ta famille** | Famille | — | Vie sociale +2, Loisirs +1 | Antoine, Elena (les autres ont une variante, voir 5.7) |

### 5.6 Les choix indisponibles

Un choix impossible reste visible : sa carte est **grisée**, avec un tampon rouge **« Indisponible »** et la raison. On ne peut pas l'ouvrir. Le jeu vérifie dans cet ordre :

| Raison | Texte affiché | Exemple |
|---|---|---|
| La situation ne le permet pas | « Tu n'as pas de job fixe. » · « Réservé aux étudiants qui ont un titre de séjour. » · « Les citoyens de l'UE n'ont pas besoin de titre de séjour. » | « Faire ton service » pour Inès |
| La limite de travail est atteinte | « Limite d'heures de travail atteinte cette semaine (3 services). » | Moussa au 4ᵉ travail de la semaine |
| L'étape du titre de séjour n'est pas possible | « Envoie d'abord ton dossier en ligne (le soir). » · « Termine d'abord ton dossier en ligne (1/2 soirs). » · « Ton rendez-vous est la semaine prochaine. » · « Ton dossier est déjà envoyé. » · « Ton titre de séjour est déjà renouvelé. » | La préfecture le lundi matin |
| Il manque un objet | « Il te faut : Plaid (boutique). » | Un imprévu sans l'objet |
| Il manque de l'argent | « Pas assez d'argent : il te faut 75 €. » | La préfecture avec 60 € |

Une seule carte est **cachée** au lieu d'être grisée : la livraison du soir pour Antoine et Moussa, qui ont déjà leur service (voir 8.2).

### 5.7 Les variantes selon la situation

Un même choix peut changer de nom, de texte ou d'effets selon la situation du personnage. C'est ce qui rend chaque personnage différent au quotidien.

| Choix | Situation | Ce qui change | Personnages |
|---|---|---|---|
| Aller en cours | Trajet d'une heure | « Une heure de RER à l'aller, une heure au retour. » Sommeil **−0,03** au lieu de −0,01 | Inès |
| Aller en cours | Apprend le français | « Suivre le cours prépare le contrôle du vendredi, mais le prof parle vite : en français, tu ne saisis pas encore tout. » **Connaissances +1** au lieu de +2 | Diego |
| Réviser | Apprend le français | « Tu relis tes cours avec un dictionnaire à côté. » Loisirs **−2** au lieu de −1 | Diego |
| Préparer ton dossier en ligne | Apprend le français | **Deux soirées** au lieu d'une ; Loisirs −2 et Sommeil −0,01 par soirée | Diego |
| Appeler ta famille | Vit chez ses parents | Devient **« Aider à la maison »** : « Courses, repas, ton petit frère à aller chercher… » Vie sociale +2, Loisirs **−1** | Inès, Moussa |
| Appeler ta famille | Famille à l'étranger | Devient **« Appel vidéo avec ta famille »** : « Avec le décalage horaire, l'appel finit souvent tard. » Vie sociale **+3**, Loisirs +1, Sommeil **−0,02** | Diego, Linh |
| Sortir avec des amis | Famille à l'étranger | « Loin de ta famille, tes amis d'ici comptent encore plus. » Vie sociale **+4** au lieu de +3 | Diego, Linh |
| Livrer des repas | Paie son loyer | « Ton loyer, c'est toi qui le paies : chaque livraison compte. » | Antoine, Diego, Linh |
| Livrer des repas | Loyer payé par les parents | « Tes parents paient ton loyer : travailler est un choix, pas une obligation. » | Elena |
| Livrer des repas | Vit chez ses parents | « Tu vis chez tes parents : cet argent est un plus, pas une obligation. » | Inès, Moussa |
| Sécher pour dormir | Bourse CROUS | « Tu récupères, mais tu rates le cours : le contrôle sera plus dur, et l'absence compte pour ta bourse CROUS. » | Antoine |
| Réviser à la BU | Bourse CROUS | « Tu avances à ton rythme, mais c'est quand même une absence : elle compte pour ta bourse CROUS. » | Antoine |
| Faire ton service | Bourse CROUS | « La bourse ne suffit pas : ton job du soir paie le reste. » | Antoine |
| Faire ton service | Hors UE | « Hors UE : tes heures de travail sont limitées par la loi. » | Moussa |

Quand plusieurs variantes pourraient s'appliquer, c'est la première de la liste du choix qui gagne.

![Fenêtre de détail : le cours d'Inès lui coûte du sommeil](images/window_cours_ines.jpg)

![Fenêtre de détail : le dossier en ligne de Diego](images/window_dossier_diego.jpg)

![Fenêtre de détail : le service de Moussa](images/window_service_moussa.jpg)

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

La carte d'une activité montre aussi le **moral avant → après** et la **scolarité avant → après** (en rouge si elle passerait sous 10/20). Réviser le week-end rapporte moins qu'une révision du soir : il n'y a pas de bonus de méthodologie.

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

La boutique n'a pas encore le style final des autres écrans.

---

## 8. Les règles de situation

Ces règles viennent de la situation de chaque personnage (fichier `data/character/characterX.tres`). Elles sont rappelées dans le briefing, sur les cartes (« Pourquoi : … ») et dans l'étiquette de situation.

### 8.1 Le loyer et les revenus

Tout se paie et se reçoit **toutes les 4 semaines**, soit 4 fois par semestre (fin des semaines 4, 8, 12 et 16).

| Qui paie le logement | Lignes du paiement | Personnages |
|---|---|---|
| Le personnage lui-même | « Loyer » −X € | Antoine, Diego, Linh |
| Ses parents | « Loyer » −X € puis « Loyer payé par tes parents » +X € (le total est nul) | Elena |
| Il vit chez ses parents | « Participation à la maison » −X €, ou « Loyer (chez tes parents) » 0 € | Moussa (−200 €), Inès (0 €) |

S'y ajoutent, selon le personnage, la **bourse** (CROUS ou au mérite), le **virement des parents** et les **abonnements** de la boutique.

### 8.2 Le job du soir et la limite de travail

- **Job fixe** (Antoine, Moussa) : le choix « Faire ton service », le soir, rapporte **45 €**.
- **Livrer des repas** rapporte **35 €**. Le matin, c'est ouvert à tous, mais c'est une absence. Le soir, la livraison n'apparaît pas pour ceux qui ont un job fixe : Antoine et Moussa ont déjà « Faire ton service », qui paie mieux (45 €) pour la même fatigue.
- **Hors UE** (Moussa, Diego, Linh) : **3 travaux par semaine au plus**, services et livraisons confondus. Au-delà, les cartes Travail sont grisées jusqu'à la semaine suivante.

### 8.3 La bourse CROUS (Antoine)

- **260 €** toutes les 4 semaines.
- Le boursier doit être assidu : chaque absence du matin est comptée sur le semestre.
- Au **4ᵉ cours séché** du semestre, la bourse est **suspendue jusqu'à la fin du semestre** (0 € aux paiements suivants). La ligne devient « Bourse CROUS (suspendue) ».
- L'étiquette affiche « Bourse : X/4 absences » (orange à 2, rouge à 3), et la fenêtre de chaque choix du matin prévient : « Ce serait ton 3ᵉ cours séché ce semestre : au 4ᵉ, ta bourse CROUS est suspendue. »
- Au semestre suivant (mode année), la bourse repart normalement.

### 8.4 La bourse au mérite (Linh)

- **350 €** toutes les 4 semaines : juste le montant de son loyer.
- Au **contrôle de la semaine 8**, il faut au moins **12/20 de scolarité**. Sinon, à la fin de la semaine, la bourse est **réduite de moitié** (175 €) jusqu'à la fin du semestre. La ligne devient « Bourse au mérite (réduite) ».
- Le paiement de la semaine 8 est encore complet : la réduction touche les paiements des semaines 12 et 16.
- L'étiquette affiche « scol. 12 en sem. 8 » (orange si la scolarité du moment est sous 12), puis « maintenue » ou « réduite ». Au survol, la bulle rappelle la règle et la scolarité actuelle.

### 8.5 Le titre de séjour et l'OQTF (Moussa, Diego, Linh)

Les étudiants **hors Union européenne** doivent renouveler leur titre de séjour pendant le premier semestre, avant une **date limite** : fin de la **semaine 6** pour Diego, **10** pour Moussa, **13** pour Linh.

| Étape | Quand | Coût | Détail |
|---|---|---|---|
| 1. **Préparer ton dossier en ligne** | Un soir | Loisirs −1 | Sur le site de l'ANEF. Diego, qui apprend le français, a besoin de **2 soirs** |
| 2. **Aller à la préfecture** | Un matin, **au moins une semaine après** l'envoi du dossier | **75 €** (timbre fiscal), Loisirs −1, Sommeil −0,01, et c'est une **absence** | Empreintes, photo, timbre fiscal |

Si le titre n'est pas renouvelé à la fin de la semaine limite, c'est la défaite **« OQTF »** (obligation de quitter le territoire français).

L'étiquette de situation suit le dossier : « Titre de séjour : fin sem. 10 » (vert, puis orange à 2 semaines de la limite, rouge « cette semaine »), et « À faire : dossier en ligne » (« dossier en ligne 1/2 » pour Diego), puis « préfecture sem. 7 », « préfecture » et enfin « renouvelé ».

**Calendrier au plus tard :**

| | Dossier envoyé au plus tard | Préfecture au plus tard |
|---|---|---|
| Diego (2 soirs) | Semaine 5 | Un matin de la semaine 6 |
| Moussa | Semaine 9 | Un matin de la semaine 10 |
| Linh | Semaine 12 | Un matin de la semaine 13 |

Elena est italienne : **citoyenne de l'UE**, elle n'a **pas de titre de séjour** à renouveler. Pour elle, les cartes du titre de séjour sont grisées avec « Les citoyens de l'UE n'ont pas besoin de titre de séjour. »

### 8.6 Les autres situations

| Situation | Effet dans le jeu | Personnages |
|---|---|---|
| **Trajet long** (une heure de RER) | Chaque cours coûte Sommeil −0,03 au lieu de −0,01 | Inès |
| **Apprend le français** | Le cours ne donne que +1 en connaissances (au lieu de +2) ; réviser coûte plus de loisirs ; le dossier en ligne prend 2 soirs | Diego |
| **Famille à l'étranger** | « Appel vidéo avec ta famille » (plus de vie sociale, moins de sommeil) ; sortir avec des amis rapporte plus de vie sociale | Diego, Linh |
| **Job fixe** | « Faire ton service » le soir (45 €) ; pas de livraison le soir | Antoine, Moussa |
| **Vit chez ses parents** | « Aider à la maison » remplace « Appeler ta famille » : on compte sur lui le soir | Inès, Moussa |
| **Loyer payé par les parents** | Travailler n'est pas une obligation | Elena |

---

## 9. La fin de la partie

L'écran de fin affiche **Victoire** (stylo vert) ou **Défaite** (stylo rouge), la raison, et un encadré : des félicitations, ou un **conseil pour la prochaine fois**.

| Fin | Quand | Texte | Conseil donné |
|---|---|---|---|
| **Victoire** | Tous les contrôles réussis jusqu'à la fin du semestre (ou des deux en mode année) | « Semestre validé : 13,2/20 de scolarité au dernier contrôle » (mode année : « Année validée · S1 : … · S2 : … ») | « Tu as su garder l'équilibre entre tes études, ton moral et ton budget… » |
| **Loyer** | L'argent ne couvre pas un paiement des 4 semaines | « Tu n'as pas pu payer ton loyer » | Garder de côté le montant de l'échéance, attention aux abonnements ; rappelle si la bourse a été suspendue ou réduite ; les petits boulots aident |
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
| **Origine** | France | France (parents venus d'Algérie) | Italie, arrivée à 13 ans | Sénégal, arrivé à 12 ans | Colombie, après le bac | Vietnam, après le bac |
| **Nationalité (jeu)** | Française | Française | Citoyenne de l'UE | Hors UE | Hors UE | Hors UE |
| **Logement** | Résidence CROUS, paie son loyer | Chez ses parents | Ses parents paient le loyer | Chez sa mère, participe | Paie son loyer | Paie son loyer |
| **Revenus** | Bourse CROUS + job du soir | — | Virement des parents | Job du soir | Virement des parents | Bourse au mérite |
| **Titre de séjour** | — | — | — (UE) | Fin semaine 10 | Fin semaine 6 | Fin semaine 13 |
| **Particularités** | Bourse perdue au 4ᵉ cours séché | 1 h de trajet ; aide à la maison | Aucune contrainte | Limite de travail ; aide à la maison | Apprend le français ; famille au loin ; limite de travail | 12/20 de scolarité exigés en semaine 8 ; seule, famille au loin ; limite de travail |

### 10.2 Antoine — natif, boursier CROUS

![Briefing d'Antoine](images/briefing_1.jpg)

> « Antoine a grandi en France et il est boursier. Il vit au CROUS et travaille le soir. S'il manque trop de cours, il perd sa bourse. »

**Statut :** français, logé en résidence CROUS, boursier CROUS, job du soir.

**Argent :** 300 € au départ. Toutes les 4 semaines : loyer −300 €, bourse CROUS +260 €, soit **−40 €**. Le job rapporte 45 € par service, sans limite.

**Ce qui le rend différent :**

- C'est le meilleur élève au départ : Connaissances 58, Méthodologie ×1,30 et Assiduité ×1,50, soit une scolarité de **16,2/20**, loin du seuil de 10.
- Mais son moral est fragile : Vie sociale 35, Loisirs 30, Sommeil ×0,95, soit un **moral de 30,9** au départ, assez près du seuil de 20.
- **Il ne peut pas sécher** : au 4ᵉ cours séché du semestre, il perd 260 € toutes les 4 semaines. Sa marge disparaît et la défaite « loyer » le guette. Même « Sécher pour dormir » quand il est épuisé a un coût.
- Le job du soir l'aide à payer, mais coûte du sommeil (−0,03) : c'est un cercle difficile entre fatigue, moral et argent.

**Conseil de jeu :** aller en cours tous les matins, alterner révisions, repos et sorties le soir, et prendre quelques services pour garder une marge.

### 10.3 Inès — native, vit chez ses parents, loin de la fac

![Briefing d'Inès](images/briefing_2.jpg)

> « Inès est née en France, ses parents viennent d'Algérie. Elle vit chez eux, à une heure de la fac. Le soir, sa famille compte aussi sur elle. »

**Statut :** française, vit chez ses parents, pas de bourse, pas de job fixe.

**Argent :** 300 € au départ. Toutes les 4 semaines : **0 €** (pas de loyer). Elle peut livrer des repas (35 €) si elle veut de l'argent en plus.

**Ce qui la rend différente :**

- **Le trajet** : chaque cours lui coûte Sommeil −0,03 au lieu de −0,01. Assister à tous les cours use son sommeil, donc son moral.
- **La famille compte sur elle** : « Appeler ta famille » devient « Aider à la maison » (Vie sociale +2 mais Loisirs −1).
- Son moral de départ est correct (47) et l'argent n'est pas un problème. Sa difficulté est la **fatigue**.

**Conseil de jeu :** placer des « Dormir tôt » régulièrement pour compenser le trajet.

### 10.4 Elena — mobilité pré-bac, citoyenne de l'UE

![Briefing d'Elena](images/briefing_3.jpg)

> « Elena est arrivée d'Italie à 13 ans, quand sa mère a été mutée à Paris. Elle a eu son bac ici et ses parents paient tout. »

**Statut :** italienne, donc citoyenne de l'UE, loyer payé par ses parents, pas de job.

**Argent :** 500 € au départ. Toutes les 4 semaines : loyer −550 €, loyer payé par ses parents +550 €, virement +100 €, soit **+100 €**.

**Ce qui la rend différente :**

- **Aucune contrainte de situation** : pas de titre de séjour (citoyenne de l'UE), pas de limite de travail, pas de bourse à protéger, et de l'argent qui rentre.
- Le **meilleur moral** du jeu : 84 au départ (Loisirs 75, Sommeil ×1,30).
- Mais la **scolarité la plus faible** : Connaissances 58, Méthodologie ×0,90 et Assiduité ×0,90, soit **10,4/20** au départ, tout juste au-dessus du seuil. Si elle sèche dès la première semaine, elle peut échouer au premier contrôle.
- Elle montre qu'**à profil de mobilité égal** (pré-bac, comme Moussa), la nationalité et l'argent de la famille changent tout.

**Conseil de jeu :** aller en cours et réviser dès la première semaine ; elle a de la marge pour le moral et l'argent.

### 10.5 Moussa — mobilité pré-bac, hors UE, aide sa mère

![Briefing de Moussa](images/briefing_4.jpg)

> « Moussa est arrivé du Sénégal à 12 ans et a eu son bac ici. Il aide sa mère à la maison. Hors UE, il doit renouveler son titre de séjour. »

**Statut :** sénégalais, hors UE, vit chez sa mère et participe aux frais, job du soir.

**Argent :** 300 € au départ. Toutes les 4 semaines : participation à la maison **−200 €**. Job 45 € par service, **3 travaux par semaine au plus**.

**Ce qui le rend différent :**

- **Il doit travailler** : sans revenu, ses 300 € ne tiennent qu'une échéance. Sur le semestre, il lui faut au moins 800 € de participation plus 75 € de préfecture.
- **La limite de travail** (hors UE) l'empêche de rattraper un retard d'argent en une seule semaine.
- **Le titre de séjour** expire fin semaine 10 : dossier en ligne un soir, puis préfecture un matin, au moins une semaine après (75 €).
- **La famille compte sur lui** : « Aider à la maison » le soir.
- Il a vécu en France depuis l'enfance comme Elena, mais il cumule les contraintes qu'elle n'a pas.

**Conseil de jeu :** 2 ou 3 services par semaine, garder 75 € pour la préfecture, envoyer le dossier tôt.

### 10.6 Diego — mobilité post-bac, apprend le français

![Briefing de Diego](images/briefing_5.jpg)

> « Diego vient de Colombie et apprend encore le français. Ses parents ont vidé leurs économies. Hors UE, il doit renouveler son titre de séjour. »

**Statut :** colombien, hors UE, paie son loyer, pas de job fixe, famille en Colombie.

**Argent :** **1 200 €** au départ (les économies des parents). Toutes les 4 semaines : loyer −450 €, virement +250 €, soit **−200 €**. Livraisons possibles (35 €), 3 travaux par semaine au plus.

**Ce qui le rend différent :**

- **La langue** : le cours ne lui donne que +1 en connaissances au lieu de +2, et réviser lui coûte deux fois plus de loisirs. Ses connaissances de départ sont aussi les plus basses (50).
- **Le titre de séjour le plus urgent** : fin **semaine 6**, et son dossier en ligne prend **deux soirs**.
- **Un capital qui fond** : 1 200 € semblent confortables, mais l'argent baisse de 200 € par échéance, plus 75 € de préfecture.
- **La solitude** : Vie sociale 25. L'appel vidéo avec sa famille et les sorties lui rapportent plus de vie sociale, mais l'appel finit tard (sommeil).
- Assidu (×1,30) : sa scolarité de départ tient (12,0/20), mais c'est la plus juste du jeu sur le semestre : environ 11/20 au dernier contrôle, même en jouant sérieusement.

**Conseil de jeu :** commencer le dossier dès la semaine 1 ou 2, aller en cours, sortir pour tenir le moral, livrer quelques repas.

### 10.7 Linh — mobilité post-bac, bourse au mérite

![Briefing de Linh](images/briefing_6.jpg)

> « Linh vient du Vietnam avec une bourse au mérite : elle doit garder une bonne scolarité. Hors UE, elle doit renouveler son titre de séjour. »

**Statut :** vietnamienne, hors UE, paie son loyer, bourse au mérite, famille au Vietnam.

**Argent :** 500 € au départ. Toutes les 4 semaines : loyer −350 €, bourse au mérite +350 €, soit **0 €**. Si la bourse est réduite : **−175 €**.

**Ce qui la rend différente :**

- **La pression des résultats** : au contrôle de la semaine 8, il lui faut au moins 12/20 de scolarité, sinon la moitié de sa bourse disparaît.
- **Méthodique et très assidue** (×1,20 et ×1,40) : **14,3/20** de scolarité au départ.
- **La plus seule** : Vie sociale **20**, la plus basse du jeu, moral de 27,5 au départ. Sortir et appeler sa famille sont vitaux.
- **Le titre de séjour** expire fin semaine 13 : le plus de marge des trois.

**Conseil de jeu :** garder sa scolarité au-dessus de 12 jusqu'au contrôle de la semaine 8, sans négliger le moral.

---

## 11. Les personnages comparés

### 11.1 Les stats de départ

| Stat | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Connaissances | 58 | **60** | 58 | 55 | 50 | 55 |
| Méthodologie | **×1,30** | ×1,10 | ×0,90 | ×1,00 | ×1,10 | ×1,20 |
| Assiduité | **×1,50** | ×1,00 | ×0,90 | ×1,20 | ×1,30 | ×1,40 |
| Vie sociale | 35 | **60** | 55 | 50 | 25 | 20 |
| Loisirs | 30 | 45 | **75** | 30 | 40 | 35 |
| Sommeil | ×0,95 | ×0,90 | **×1,30** | ×0,90 | ×1,00 | ×1,00 |
| **Moral de départ** | 30,9 | 47,3 | **84,5** | 36,0 | 32,5 | 27,5 |
| **Scolarité de départ** | **16,2** | 12,6 | 10,4 | 12,1 | 12,0 | 14,3 |

### 11.2 L'argent

| | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Argent de départ | 300 € | 300 € | 500 € | 300 € | **1 200 €** | 500 € |
| Logement (toutes les 4 sem.) | −300 € | 0 € | −550 € +550 € | −200 € | −450 € | −350 € |
| Bourse | +260 € (CROUS) | — | — | — | — | +350 € (mérite) |
| Virement des parents | — | — | +100 € | — | +250 € | — |
| **Total toutes les 4 semaines** | **−40 €** | **0 €** | **+100 €** | **−200 €** | **−200 €** | **0 €** |
| Préfecture | — | — | — | −75 € | −75 € | −75 € |
| Job fixe (soir) | 45 € | — | — | 45 € | — | — |
| Livraisons (35 €) | Le matin | Oui | Oui | Le matin | Oui | Oui |
| Limite de travail | Aucune | Aucune | Aucune | 3 / semaine | 3 / semaine | 3 / semaine |

### 11.3 Ce qui arrive dans les mêmes situations

| Situation | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| **Ne jamais travailler ni rien acheter du semestre** (argent à la fin) | 140 € | 300 € | 900 € | **Défaite avant la fin** : « loyer » en semaine 8, ses 300 € ne couvrant pas deux participations | 325 € | 425 € (75 € si bourse réduite) |
| **Sécher 4 cours dans le semestre** | **Bourse suspendue** : −300 € par échéance ensuite | Assiduité en baisse | Assiduité en baisse | Assiduité en baisse | Assiduité en baisse | Assiduité en baisse, et risque pour le contrôle de la semaine 8 |
| **Scolarité de 11/20 au contrôle de la semaine 8** | Rien | Rien | Rien | Rien | Rien | **Bourse réduite** : 175 € au lieu de 350 € |
| **Vouloir travailler 5 soirs dans la semaine** | 5 services (225 €) | 5 livraisons (175 €) | 5 livraisons (175 €) | **3 au plus** (135 €) | **3 au plus** (105 €) | **3 au plus** (105 €) |
| **Aller en cours** | Effets normaux | Sommeil −0,03 (trajet) | Effets normaux | Effets normaux | Connaissances +1 au lieu de +2 (langue) | Effets normaux |
| **Réviser le soir** | Loisirs −1 | Loisirs −1 | Loisirs −1 | Loisirs −1 | **Loisirs −2** | Loisirs −1 |
| **Le soir « famille »** | Appeler ta famille (VS +2, Lois. +1) | Aider à la maison (VS +2, Lois. −1) | Appeler ta famille (VS +2, Lois. +1) | Aider à la maison (VS +2, Lois. −1) | Appel vidéo (VS +3, Lois. +1, Somm. −0,02) | Appel vidéo (VS +3, Lois. +1, Somm. −0,02) |
| **Sortir avec des amis** | VS +3 | VS +3 | VS +3 | VS +3 | **VS +4** | **VS +4** |
| **Titre de séjour** | Pas concerné | Pas concernée | Pas concernée (UE) | 1 soir + préfecture avant fin sem. 10 | **2 soirs** + préfecture avant fin sem. 6 | 1 soir + préfecture avant fin sem. 13 |
| **Imprévu à 80 € (serrurier)** | Pèse lourd (300 € de départ) | Supportable | Facile | Pèse lourd | Facile au début | Supportable |

### 11.4 Les choix disponibles

✅ disponible · ⛔ grisé (raison) · 🔁 variante propre au personnage

| Choix | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Aller en cours (matin) | ✅ | 🔁 trajet | ✅ | ✅ | 🔁 langue | ✅ |
| Sécher pour dormir (matin) | 🔁 CROUS | ✅ | ✅ | ✅ | ✅ | ✅ |
| Réviser à la BU (matin) | 🔁 CROUS | ✅ | ✅ | ✅ | ✅ | ✅ |
| Aller à la préfecture (matin) | ⛔ pas de titre | ⛔ pas de titre | ⛔ citoyenne de l'UE | ✅ après le dossier | ✅ après le dossier | ✅ après le dossier |
| Livrer des repas (matin et soir) | ✅ matin seulement | ✅ | ✅ | ✅ 3/sem., matin seulement | ✅ 3/sem. | ✅ 3/sem. |
| Réviser (soir) | ✅ | ✅ | ✅ | ✅ | 🔁 langue | ✅ |
| Sortir avec des amis (soir) | ✅ | ✅ | ✅ | ✅ | 🔁 famille au loin | 🔁 famille au loin |
| Se détendre chez toi (soir) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Dormir tôt (soir) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Faire ton service (soir) | 🔁 CROUS | ⛔ pas de job | ⛔ pas de job | ✅ 3/sem. | ⛔ pas de job | ⛔ pas de job |
| Préparer ton dossier en ligne (soir) | ⛔ pas de titre | ⛔ pas de titre | ⛔ citoyenne de l'UE | ✅ 1 soir | 🔁 2 soirs | ✅ 1 soir |
| Famille (soir) | Appeler ta famille | 🔁 Aider à la maison | Appeler ta famille | 🔁 Aider à la maison | 🔁 Appel vidéo | 🔁 Appel vidéo |
| **Cartes accessibles (matin + soir)** | 4 + 6 | 4 + 6 | 4 + 6 | 5 + 7 | 5 + 7 | 5 + 7 |

Le matin compte 5 cartes et le soir 8, sauf pour Antoine et Moussa : leur soir n'a que 7 cartes, car la livraison n'y apparaît pas.

### 11.5 Les difficultés de chacun

| | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Scolarité | Facile | Moyenne | **Difficile** au début | Moyenne | **Difficile** | Facile |
| Moral | Fragile | Moyen | Facile | Moyen | Fragile | **Fragile** |
| Argent | Juste | Facile | Facile | **Difficile** | Moyen | Moyen |
| Administratif | — | — | — | Moyen | **Urgent** | Facile |
| Principal piège | Sécher 4 fois | La fatigue du trajet | Sécher dès le début | Ne pas travailler assez | Oublier le dossier | Moins de 12 en semaine 8 |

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

**Résultats (20 parties par case, avec les règles actuelles) :**

| Personnage | Sérieux | Équilibré | Hasard |
|---|---|---|---|
| Antoine | **100 %** de victoires · scolarité finale 14,4 | **100 %** · 12,8 | **0 %** (19 échecs scolaires, semaines 3 à 7, et 1 loyer) |
| Inès | **100 %** · 12,9 | **100 %** · 12,7 | **0 %** (20 échecs, semaines 2 à 7) |
| Elena | **100 %** · 14,5 | **100 %** · 13,0 | **0 %** (20 échecs, semaines 1 à 5) |
| Moussa | **100 %** · 14,0 | **100 %** · 12,9 | **0 %** (20 échecs, semaines 2 à 5) |
| Diego | **100 %** · 11,1 | **100 %** · 11,6 | **0 %** (20 échecs, semaines 2 à 5) |
| Linh | **100 %** · 14,4 | **100 %** · 13,0 | **0 %** (20 échecs, semaines 3 à 6) |

**Le détail des parties du joueur sérieux (moyennes sur 20 parties) :**

| | Antoine | Inès | Elena | Moussa | Diego | Linh |
|---|---|---|---|---|---|---|
| Scolarité au dernier contrôle | 14,4 | 12,9 | 14,5 | 14,0 | 11,1 | 14,4 |
| Scolarité la plus basse à un contrôle | 13,7 | 12,8 | 13,8 | 12,5 | 10,9 | 13,6 |
| Argent à la fin | 125 € | 132 € | 226 € | 136 € | 109 € | 128 € |
| Moral le plus bas | 30 | 25 | 63 | 25 | 26 | 27 |
| Travaux par semaine | 1,0 | 0,9 | 0,2 | **2,0** | 1,1 | 0,8 |

**Ce que montrent ces résultats :**

- Un joueur qui joue sérieusement gagne avec tous les personnages : le jeu est **faisable**.
- Un joueur au hasard perd toujours, presque toujours par échec scolaire, entre la semaine 1 et la semaine 7 : le contrôle ne laisse rien au hasard, et sans cours ni révision les connaissances fondent. Les **choix comptent**.
- En jeu équilibré aussi, tout le monde gagne. Antoine reste exposé : le joueur équilibré sèche pour dormir quand il est épuisé, et sa bourse CROUS est alors suspendue (5 parties sur 20). Avant le réglage de son sommeil, elle l'était dans toutes les parties, avec 2 défaites « loyer ».
- Diego a la scolarité la plus juste (environ 11/20 en jouant sérieusement) et le moins d'argent à la fin : la langue et le loyer pèsent.
- Moussa est celui qui travaille le plus : 2 services par semaine en moyenne, pour une limite légale de 3. Il n'a presque pas de marge pour rattraper un retard.
- Linh ne finit plus mieux que les natifs (128 €) : sa bourse couvre juste son loyer, et sans elle tout le reste vient de son travail.
- Le moral le plus bas tourne autour de 25 à 30 pour presque tous, assez près du seuil de 20. Seule Elena n'est jamais inquiétée (63) : c'est l'effet de sa situation, pas de son jeu.

**Réglages faits grâce aux simulations :**

| Personnage | Avant | Après | Pourquoi |
|---|---|---|---|
| Antoine | Loisirs 20, Sommeil ×0,80 | Loisirs 30, Sommeil ×0,85 | Il commençait avec un moral de 22, à 2 points de la dépression : 15 % de dépressions même en jouant sérieusement |
| Diego | 1 000 € au départ, virement de 200 € | 1 200 €, virement de 250 € | 55 % de défaites « loyer » en jouant sérieusement |
| Elena | Connaissances 52,5 (moyenne de son ancienne science et de son ancienne littérature) | Connaissances 58 | Avec un travail de ×0,90, elle aurait commencé à 9,5/20 de scolarité, sous le seuil : défaite possible dès le premier contrôle |
| Moussa | Participation à la maison 150 € | 200 € | Il finissait avec plus d'argent qu'Antoine et Inès, en travaillant 1,8 fois par semaine. Il travaille maintenant 2 fois par semaine sur les 3 permises, et ses 300 € ne tiennent plus qu'une échéance |
| Linh | Bourse au mérite 420 € | 350 € | Elle finissait avec 201 €, bien plus que les natifs. Baisser ses connaissances ou sa méthodologie ne changeait presque rien : le joueur sérieux rattrape en allant en cours |
| Antoine | Sommeil ×0,85 | Sommeil ×0,95 | En jeu équilibré, il séchait pour dormir et perdait sa bourse CROUS dans presque toutes les parties : 6 défaites « loyer » sur 40. Avec ×0,90 ou ×0,92, c'était pire ; avec ×0,95, il gagne 39 parties sur 40. Un natif ne doit pas être plus exposé que les personnages hors UE |

---

## 13. Les règles tirées du réel (« TODO à vérifier »)

Les règles inspirées de la réalité sont marquées dans le code par un commentaire **`TODO à vérifier`**, pour qu'on vérifie les sources avant la présentation. Certaines valeurs sont des **choix de jeu** assumés (simplifiés pour rester jouables).

| Règle du jeu | Valeur dans le jeu | Ce que dit la réalité (à vérifier) | Où |
|---|---|---|---|
| Limite de travail hors UE | 3 travaux par semaine | 964 heures par an (60 % de la durée légale), soit environ 20 h par semaine avec un titre de séjour étudiant | `game_manager.gd` |
| Bourse CROUS et assiduité | Suspendue au 4ᵉ cours séché | Le boursier doit être assidu aux cours et aux examens, sinon le versement peut être suspendu et le CROUS peut demander le remboursement. Le chiffre de 4 est un choix de jeu | `game_manager.gd` |
| Montant de la bourse CROUS | 260 € toutes les 4 semaines | En 2025-2026, de 1 450 € à 6 300 € par an selon l'échelon, versés sur 10 mois : 260 € correspond à un échelon moyen | `character_data.gd` |
| Bourse au mérite | 12/20 de scolarité au contrôle de la semaine 8, sinon −50 % | Les bourses d'excellence (gouvernement du pays d'origine, universités) demandent souvent une moyenne minimale. Le seuil et la baisse sont des choix de jeu | `game_manager.gd` |
| Validation du semestre | 10/20 de scolarité à chaque contrôle | À l'université, un semestre se valide avec 10/20 de moyenne, avec compensation entre les matières. Le jeu simplifie : un contrôle par semaine, sans compensation | `friday_test.gd` |
| Délai avant la préfecture | 1 semaine après le dossier | Le délai pour obtenir un rendez-vous après le dépôt sur l'ANEF varie selon les préfectures | `game_manager.gd` |
| Prix du renouvellement | 75 € | 50 € de taxe + 25 € de droit de timbre pour un titre de séjour étudiant | `game_manager.gd` |
| Quand renouveler | Avant la semaine limite | La demande se fait sur l'ANEF, entre 4 et 2 mois avant la fin du titre de séjour | `end_game.gd` |
| Citoyens de l'UE | Pas de titre de séjour | Depuis la loi du 26 novembre 2003, les citoyens de l'UE, de l'EEE et de la Suisse n'ont pas besoin de titre de séjour (directive 2004/38/CE, CESEDA articles L.233-1 et suivants) | `situation.gd` |

---

## 14. Points ouverts

- **Mode année** : les détails restent à décider (ce qui pourrait changer au second semestre, deuxième titre de séjour, nouveaux décors…). Pour l'instant, le second semestre a les mêmes règles que le premier.
- **Événements propres aux personnages** : les 24 anciens événements personnalisés ont été supprimés à l'étape (e). Leurs idées (bourse en retard, garant, chute du peso, cours trop rapide…) sont en partie devenues des règles. Les fichiers restent dans l'historique git.
- **« Semaine sans loisirs »** : une idée non retenue, car le week-end devait rester inchangé.
- **Boutique** : elle n'a pas encore le style final.
- **README** : il décrit encore l'ancienne version (quatre personnages, une année, un mode infini) et doit être mis à jour.

---

## Annexe A — Documentation technique

### A.1 Le projet

- Moteur : **Godot 4.7**, langage **GDScript**.
- Le projet Godot est dans le dossier `game/`.
- Conventions de nommage : voir `docs/naming_rules.md` (`snake_case` pour les variables et fonctions, `PascalCase` pour les classes, `SCREAMING_SNAKE_CASE` pour les constantes, `is_` / `has_` / `can_` pour les booléens). Les commentaires du code sont en anglais simple ; les textes du jeu sont en français.

### A.2 Où sont les règles

| Fichier | Contenu |
|---|---|
| `core/autoload/game_manager.gd` | **Le cœur du jeu** (autoload `GameManager`) : toutes les constantes de règles, l'état de la partie, le déroulé des semaines, les paiements, les bourses, le titre de séjour, l'usure, les défaites |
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
| `CROUS_MAX_ABSENCES` | 4 | Cours séchés avant la suspension de la bourse CROUS |
| `MERIT_REVIEW_WEEK` / `MERIT_MIN_SCORE` / `MERIT_REDUCED_RATE` | 8 / 12,0 / 0,5 | Contrôle de la bourse au mérite |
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

- **Stats** : `knowledge`, `social_life`, `hobby` (0 à 100) ; `methodology`, `attendance`, `sleep` (×0,5 à ×2).
- **Situation** : `mobility` (profil), `nationality` (Française, Citoyen de l'UE, Hors UE), `rent_payer` (lui-même, ses parents, vit chez ses parents), `has_job`, `scholarship` (aucune, CROUS, mérite), `is_learning_french`, `is_family_abroad`, `has_long_commute`, `residence_permit_week` (0 = pas de titre de séjour).
- **Money** : `starting_money`, `rent_amount`, `scholarship_amount`, `family_support`.

Le briefing, l'étiquette du porte-monnaie, l'étiquette de situation et les règles se mettent à jour seuls à partir de ces valeurs.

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

### A.10 Régénérer le PDF de cette documentation

Le PDF est produit à partir de ce fichier Markdown avec Python 3 et Google Chrome ou Microsoft Edge :

```bash
python docs/build_pdf.py
```

---

## Annexe B — Glossaire

| Terme | Signification |
|---|---|
| **ANEF** | Administration numérique pour les étrangers en France : le site où l'on dépose sa demande de titre de séjour |
| **BU** | Bibliothèque universitaire |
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
