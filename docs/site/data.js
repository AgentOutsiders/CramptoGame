// Data of the game, copied from the files of game/data/ (characters, choices, Imprévus, items)
// Generated on 2026-12-17: if the data of the game changes, this file must be updated
const GAME_DATA = {
 "characters": [
  {
   "id": 1,
   "name": "Antoine",
   "mobility": 0,
   "description": "Antoine a grandi en France et vit chez ses parents, près de la fac. Son point fort : un très bon niveau scolaire.",
   "stats": {
    "knowledge": 60,
    "methodology": 1.3,
    "attendance": 1.4,
    "sleep": 1.0,
    "social": 50,
    "leisure": 45
   },
   "nationality": 0,
   "rentPayer": 2,
   "hasJob": false,
   "scholarship": 0,
   "isLearningFrench": false,
   "isFamilyAbroad": false,
   "hasLongCommute": false,
   "permitWeek": 0,
   "permitFileByParentsWeek": 0,
   "startingMoney": 300,
   "rent": 0,
   "scholarshipAmount": 0,
   "familySupport": 0
  },
  {
   "id": 2,
   "name": "Inès",
   "mobility": 0,
   "description": "Inès est née en France, ses parents viennent d'Algérie. Elle vit chez eux et a mis de côté l'argent de ses jobs d'été : son point fort, c'est son budget.",
   "stats": {
    "knowledge": 60,
    "methodology": 1.1,
    "attendance": 1.1,
    "sleep": 1.0,
    "social": 60,
    "leisure": 45
   },
   "nationality": 0,
   "rentPayer": 2,
   "hasJob": false,
   "scholarship": 0,
   "isLearningFrench": false,
   "isFamilyAbroad": false,
   "hasLongCommute": false,
   "permitWeek": 0,
   "permitFileByParentsWeek": 0,
   "startingMoney": 1500,
   "rent": 0,
   "scholarshipAmount": 0,
   "familySupport": 0
  },
  {
   "id": 3,
   "name": "Elena",
   "mobility": 1,
   "description": "Elena est arrivée d'Italie à 15 ans pour finir le lycée en France. Elle vit dans une famille d'accueil, payée en partie par ses parents, et a un job fixe le soir.",
   "stats": {
    "knowledge": 55,
    "methodology": 1.0,
    "attendance": 1.1,
    "sleep": 0.95,
    "social": 40,
    "leisure": 45
   },
   "nationality": 1,
   "rentPayer": 3,
   "hasJob": true,
   "scholarship": 0,
   "isLearningFrench": false,
   "isFamilyAbroad": true,
   "hasLongCommute": false,
   "permitWeek": 0,
   "permitFileByParentsWeek": 0,
   "startingMoney": 500,
   "rent": 450,
   "scholarshipAmount": 0,
   "familySupport": 250
  },
  {
   "id": 4,
   "name": "Moussa",
   "mobility": 1,
   "description": "Moussa est arrivé du Sénégal à 14 ans. Il vit dans une famille d'accueil et a un job fixe le soir. Hors UE, il renouvelle son titre de séjour, mais ses parents font le dossier.",
   "stats": {
    "knowledge": 55,
    "methodology": 1.0,
    "attendance": 1.1,
    "sleep": 0.95,
    "social": 40,
    "leisure": 45
   },
   "nationality": 2,
   "rentPayer": 3,
   "hasJob": true,
   "scholarship": 0,
   "isLearningFrench": false,
   "isFamilyAbroad": true,
   "hasLongCommute": false,
   "permitWeek": 10,
   "permitFileByParentsWeek": 1,
   "startingMoney": 500,
   "rent": 450,
   "scholarshipAmount": 0,
   "familySupport": 250
  },
  {
   "id": 5,
   "name": "Diego",
   "mobility": 2,
   "description": "Diego vient de Colombie et apprend encore le français. Il vit en colocation, avec l'aide au logement. Hors UE, il doit renouveler seul son titre de séjour.",
   "stats": {
    "knowledge": 52,
    "methodology": 1.0,
    "attendance": 1.0,
    "sleep": 0.95,
    "social": 25,
    "leisure": 40
   },
   "nationality": 2,
   "rentPayer": 0,
   "hasJob": false,
   "scholarship": 3,
   "isLearningFrench": true,
   "isFamilyAbroad": true,
   "hasLongCommute": false,
   "permitWeek": 6,
   "permitFileByParentsWeek": 0,
   "startingMoney": 700,
   "rent": 450,
   "scholarshipAmount": 200,
   "familySupport": 0
  },
  {
   "id": 6,
   "name": "Linh",
   "mobility": 2,
   "description": "Linh a grandi en Allemagne, dans une famille d'origine vietnamienne. Arrivée en France après le bac, elle vit en colocation avec l'aide au logement.",
   "stats": {
    "knowledge": 52,
    "methodology": 1.06,
    "attendance": 1.04,
    "sleep": 1.0,
    "social": 25,
    "leisure": 35
   },
   "nationality": 1,
   "rentPayer": 0,
   "hasJob": false,
   "scholarship": 3,
   "isLearningFrench": false,
   "isFamilyAbroad": true,
   "hasLongCommute": false,
   "permitWeek": 0,
   "permitFileByParentsWeek": 0,
   "startingMoney": 500,
   "rent": 450,
   "scholarshipAmount": 200,
   "familySupport": 0
  }
 ],
 "choices": [
  {
   "name": "Aller en cours",
   "description": "Tu suis le cours et tu prends des notes.",
   "explanation": "Suivre le cours prépare le contrôle du vendredi.",
   "money": 0,
   "effects": [
    [
     "knowledge",
     2
    ],
    [
     "attendance",
     0.01
    ],
    [
     "sleep",
     -0.01
    ]
   ],
   "id": "aller_en_cours",
   "category": "Cours",
   "morning": true,
   "evening": false,
   "order": 0,
   "conditions": [],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": [
    {
     "condition": "HAS_LONG_COMMUTE",
     "name": "",
     "description": "Une heure de RER à l'aller, une heure au retour.",
     "explanation": "Suivre le cours prépare le contrôle du vendredi, mais tu vis loin de la fac : chaque cours te coûte du sommeil.",
     "ownEffects": true,
     "money": 0,
     "effects": [
      [
       "knowledge",
       2
      ],
      [
       "attendance",
       0.01
      ],
      [
       "sleep",
       -0.03
      ]
     ]
    },
    {
     "condition": "IS_LEARNING_FRENCH",
     "name": "",
     "description": "",
     "explanation": "Suivre le cours prépare le contrôle du vendredi, mais le prof parle vite : en français, tu ne saisis pas encore tout.",
     "ownEffects": true,
     "money": 0,
     "effects": [
      [
       "knowledge",
       1
      ],
      [
       "attendance",
       0.01
      ],
      [
       "sleep",
       -0.01
      ]
     ]
    }
   ]
  },
  {
   "name": "Sécher pour dormir",
   "description": "Tu éteins le réveil et tu te rendors.",
   "explanation": "Tu récupères, mais tu rates le cours : le contrôle sera plus dur.",
   "money": 0,
   "effects": [
    [
     "sleep",
     0.04
    ]
   ],
   "id": "secher_pour_dormir",
   "category": "Repos",
   "morning": true,
   "evening": false,
   "order": 1,
   "conditions": [],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": [
    {
     "condition": "HAS_CROUS_SCHOLARSHIP",
     "name": "",
     "description": "",
     "explanation": "Tu récupères, mais tu rates le cours : le contrôle sera plus dur, et l'absence compte pour ta bourse CROUS.",
     "ownEffects": false,
     "money": 0,
     "effects": []
    }
   ]
  },
  {
   "name": "Réviser à la BU",
   "description": "Tu sautes le cours pour avancer tes fiches au calme.",
   "explanation": "Tu avances à ton rythme, mais c'est quand même une absence.",
   "money": 0,
   "effects": [
    [
     "knowledge",
     1
    ],
    [
     "methodology",
     0.02
    ]
   ],
   "id": "reviser_a_la_bu",
   "category": "Révisions",
   "morning": true,
   "evening": false,
   "order": 2,
   "conditions": [],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": [
    {
     "condition": "HAS_CROUS_SCHOLARSHIP",
     "name": "",
     "description": "",
     "explanation": "Tu avances à ton rythme, mais c'est quand même une absence : elle compte pour ta bourse CROUS.",
     "ownEffects": false,
     "money": 0,
     "effects": []
    }
   ]
  },
  {
   "name": "Aller à la préfecture",
   "description": "Ton rendez-vous au guichet des étrangers : empreintes, photo et timbre fiscal à payer.",
   "explanation": "C'est la dernière étape pour renouveler ton titre de séjour.",
   "money": -75,
   "effects": [
    [
     "leisure",
     -1
    ],
    [
     "sleep",
     -0.01
    ]
   ],
   "id": "aller_a_la_prefecture",
   "category": "Administratif",
   "morning": true,
   "evening": false,
   "order": 4,
   "conditions": [
    "HAS_RESIDENCE_PERMIT"
   ],
   "eveningHiddenConditions": [],
   "permitStep": 2,
   "variants": []
  },
  {
   "name": "Réviser",
   "description": "Tu relis tes cours et tu fais des exercices.",
   "explanation": "Réviser le soir fait nettement monter ta scolarité avant le contrôle.",
   "money": 0,
   "effects": [
    [
     "knowledge",
     2
    ],
    [
     "methodology",
     0.01
    ],
    [
     "leisure",
     -1
    ]
   ],
   "id": "reviser",
   "category": "Révisions",
   "morning": false,
   "evening": true,
   "order": 10,
   "conditions": [],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": [
    {
     "condition": "IS_LEARNING_FRENCH",
     "name": "",
     "description": "Tu relis tes cours avec un dictionnaire à côté.",
     "explanation": "Réviser en français te prend plus de temps qu'aux autres.",
     "ownEffects": true,
     "money": 0,
     "effects": [
      [
       "knowledge",
       2
      ],
      [
       "methodology",
       0.01
      ],
      [
       "leisure",
       -2
      ]
     ]
    }
   ]
  },
  {
   "name": "Sortir avec des amis",
   "description": "Un verre en terrasse avec ta promo.",
   "explanation": "Voir du monde fait du bien au moral, mais la nuit sera courte.",
   "money": -15,
   "effects": [
    [
     "social",
     3
    ],
    [
     "leisure",
     2
    ],
    [
     "sleep",
     -0.03
    ]
   ],
   "id": "sortir_avec_des_amis",
   "category": "Loisirs",
   "morning": false,
   "evening": true,
   "order": 11,
   "conditions": [],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": [
    {
     "condition": "IS_FAMILY_ABROAD",
     "name": "",
     "description": "",
     "explanation": "Loin de ta famille, tes amis d'ici comptent encore plus.",
     "ownEffects": true,
     "money": -15,
     "effects": [
      [
       "social",
       4
      ],
      [
       "leisure",
       2
      ],
      [
       "sleep",
       -0.03
      ]
     ]
    }
   ]
  },
  {
   "name": "Se détendre chez toi",
   "description": "Une série, un jeu ou de la musique.",
   "explanation": "Souffler un peu compte autant que réviser.",
   "money": 0,
   "effects": [
    [
     "leisure",
     3
    ]
   ],
   "id": "se_detendre",
   "category": "Loisirs",
   "morning": false,
   "evening": true,
   "order": 12,
   "conditions": [],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": []
  },
  {
   "name": "Dormir tôt",
   "description": "Extinction des feux à 22 h.",
   "explanation": "Une vraie nuit de sommeil : tu seras en forme demain.",
   "money": 0,
   "effects": [
    [
     "sleep",
     0.04
    ]
   ],
   "id": "dormir_tot",
   "category": "Repos",
   "morning": false,
   "evening": true,
   "order": 13,
   "conditions": [],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": []
  },
  {
   "name": "Faire ton service",
   "description": "Ton job fixe du soir, jusqu'à la fermeture.",
   "explanation": "Ton job fixe paie une partie de tes dépenses.",
   "money": 45,
   "effects": [
    [
     "sleep",
     -0.03
    ],
    [
     "leisure",
     -1
    ]
   ],
   "id": "travailler",
   "category": "Travail",
   "morning": false,
   "evening": true,
   "order": 14,
   "conditions": [
    "HAS_JOB",
    "CAN_WORK_MORE"
   ],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": [
    {
     "condition": "HAS_CROUS_SCHOLARSHIP",
     "name": "",
     "description": "",
     "explanation": "La bourse ne suffit pas : ton job fixe du soir paie le reste.",
     "ownEffects": false,
     "money": 0,
     "effects": []
    },
    {
     "condition": "HAS_WORK_LIMIT",
     "name": "",
     "description": "",
     "explanation": "Hors UE : tes heures de travail sont limitées par la loi.",
     "ownEffects": false,
     "money": 0,
     "effects": []
    }
   ]
  },
  {
   "name": "Livrer des repas",
   "description": "Quelques heures à vélo pour une plateforme de livraison.",
   "explanation": "Un peu d'argent en plus, au prix de ta fatigue.",
   "money": 35,
   "effects": [
    [
     "sleep",
     -0.02
    ],
    [
     "leisure",
     -1
    ]
   ],
   "id": "livrer_des_repas",
   "category": "Travail",
   "morning": true,
   "evening": true,
   "order": 15,
   "conditions": [
    "CAN_WORK_MORE"
   ],
   "eveningHiddenConditions": [
    "HAS_JOB"
   ],
   "permitStep": 0,
   "variants": [
    {
     "condition": "PAYS_OWN_RENT",
     "name": "",
     "description": "",
     "explanation": "Ton loyer, c'est toi qui le paies : chaque livraison compte.",
     "ownEffects": false,
     "money": 0,
     "effects": []
    },
    {
     "condition": "RENT_PAID_BY_PARENTS",
     "name": "",
     "description": "",
     "explanation": "Tes parents paient ton loyer : travailler est un choix, pas une obligation.",
     "ownEffects": false,
     "money": 0,
     "effects": []
    },
    {
     "condition": "LIVES_WITH_PARENTS",
     "name": "",
     "description": "",
     "explanation": "Tu vis chez tes parents : cet argent est un plus, pas une obligation.",
     "ownEffects": false,
     "money": 0,
     "effects": []
    },
    {
     "condition": "LIVES_IN_HOST_FAMILY",
     "name": "",
     "description": "",
     "explanation": "Tes parents ne paient qu'une partie de ta famille d'accueil : le reste, c'est toi qui le paies.",
     "ownEffects": false,
     "money": 0,
     "effects": []
    }
   ]
  },
  {
   "name": "Préparer ton dossier en ligne",
   "description": "Formulaires et justificatifs sur le site de l'ANEF : certificat de scolarité, ressources, logement.",
   "explanation": "C'est la première étape pour renouveler ton titre de séjour. Le rendez-vous à la préfecture vient au moins une semaine après.",
   "money": 0,
   "effects": [
    [
     "leisure",
     -1
    ]
   ],
   "id": "dossier_en_ligne",
   "category": "Administratif",
   "morning": false,
   "evening": true,
   "order": 16,
   "conditions": [
    "HAS_RESIDENCE_PERMIT"
   ],
   "eveningHiddenConditions": [
    "PERMIT_FILE_BY_PARENTS"
   ],
   "permitStep": 1,
   "variants": [
    {
     "condition": "IS_LEARNING_FRENCH",
     "name": "",
     "description": "",
     "explanation": "C'est la première étape pour renouveler ton titre de séjour. En français, les formulaires te prennent deux soirées au lieu d'une.",
     "ownEffects": true,
     "money": 0,
     "effects": [
      [
       "leisure",
       -2
      ],
      [
       "sleep",
       -0.01
      ]
     ]
    }
   ]
  },
  {
   "name": "Appeler ta famille",
   "description": "Des nouvelles de tout le monde.",
   "explanation": "Garder le lien avec tes proches aide à tenir.",
   "money": 0,
   "effects": [
    [
     "social",
     2
    ],
    [
     "leisure",
     1
    ]
   ],
   "id": "famille",
   "category": "Famille",
   "morning": false,
   "evening": true,
   "order": 17,
   "conditions": [],
   "eveningHiddenConditions": [],
   "permitStep": 0,
   "variants": [
    {
     "condition": "LIVES_WITH_PARENTS",
     "name": "Aider à la maison",
     "description": "Courses, repas, ton petit frère à aller chercher...",
     "explanation": "Tu vis chez tes parents : ils comptent aussi sur toi.",
     "ownEffects": true,
     "money": 0,
     "effects": [
      [
       "social",
       2
      ],
      [
       "leisure",
       -1
      ]
     ]
    }
   ]
  }
 ],
 "events": [
  {
   "title": "Abonnement oublié",
   "description": "Un essai gratuit s'est transformé en abonnement payant sans que tu le voies.",
   "choices": [
    {
     "name": "Payer et résilier",
     "description": "Tu payes le mois et tu résilies, c'est fini.",
     "explanation": "",
     "money": -15,
     "effects": []
    },
    {
     "name": "Réclamer un remboursement",
     "description": "Mails, formulaires, relances : tu y passes des heures.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "leisure",
       -3
      ]
     ]
    }
   ]
  },
  {
   "title": "Ami au moral bas",
   "description": "Ton meilleur ami a le moral à zéro et a besoin de se changer les idées.",
   "choices": [
    {
     "name": "Utiliser un ticket de cinéma",
     "description": "Un bon film, et il retrouve le sourire.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Ticket de cinéma",
     "usedUp": true
    },
    {
     "name": "Ne rien proposer",
     "description": "Il se sent seul, et tu t'en veux de ne pas l'avoir aidé.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "social",
       -4
      ]
     ]
    }
   ]
  },
  {
   "title": "Ampoule grillée",
   "description": "L'ampoule de ta chambre grille et il n'en reste aucune.",
   "choices": [
    {
     "name": "Allumer ta lampe de bureau",
     "description": "Ta lampe éclaire ton bureau, tu travailles normalement.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Lampe de bureau",
     "usedUp": false
    },
    {
     "name": "Travailler dans la pénombre",
     "description": "Tu te fatigues les yeux et tu travailles moins bien.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.02
      ],
      [
       "sleep",
       -0.02
      ]
     ]
    }
   ]
  },
  {
   "title": "Cagnotte d'anniversaire",
   "description": "Tes amis font une cagnotte pour l'anniversaire d'un ami commun.",
   "choices": [
    {
     "name": "Participer",
     "description": "Tu donnes ta part et tu signes la carte avec les autres.",
     "explanation": "",
     "money": -10,
     "effects": []
    },
    {
     "name": "Ne pas participer",
     "description": "Ton nom est le seul qui manque sur la carte, et ça se remarque.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "social",
       -3
      ]
     ]
    }
   ]
  },
  {
   "title": "Carte étudiante perdue",
   "description": "Tu as perdu ta carte étudiante, et avec elle l'accès à la BU et au resto U.",
   "choices": [
    {
     "name": "Payer une nouvelle carte",
     "description": "Les frais de duplicata sont payés, tout redevient normal.",
     "explanation": "",
     "money": -10,
     "effects": []
    },
    {
     "name": "Attendre qu'elle réapparaisse",
     "description": "Sans carte, plus de BU ni de tarif étudiant : tu travailles moins bien.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.03
      ],
      [
       "leisure",
       -1
      ]
     ]
    }
   ]
  },
  {
   "title": "Chargeur cassé",
   "description": "Le câble de ton chargeur d'ordinateur est coupé, l'ordinateur ne charge plus.",
   "choices": [
    {
     "name": "Travailler sur la tablette",
     "description": "Ta tablette prend le relais le temps d'en commander un autre.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Tablette",
     "usedUp": false
    },
    {
     "name": "T'en passer",
     "description": "Sans ordinateur, plus de travail ni de séries pendant des jours.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.03
      ],
      [
       "leisure",
       -1
      ]
     ]
    }
   ]
  },
  {
   "title": "Chauffage en panne",
   "description": "Le chauffage tombe en panne et la réparation prend une semaine.",
   "choices": [
    {
     "name": "Sortir ton plaid",
     "description": "Sous ton plaid, tu travailles au chaud.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Plaid",
     "usedUp": false
    },
    {
     "name": "Avoir froid",
     "description": "Tu grelottes en travaillant et tu dors mal.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.04
      ],
      [
       "leisure",
       -2
      ]
     ]
    }
   ]
  },
  {
   "title": "Chaussures trouées",
   "description": "La semelle de tes chaussures se décolle, l'eau rentre à chaque pas.",
   "choices": [
    {
     "name": "Mettre tes baskets",
     "description": "Tes baskets de running te gardent les pieds au sec.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Baskets de running",
     "usedUp": false
    },
    {
     "name": "Garder tes chaussures",
     "description": "Pieds mouillés et froids : tu attrapes un rhume.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.04
      ],
      [
       "leisure",
       -2
      ]
     ]
    }
   ]
  },
  {
   "title": "Comptes du mois",
   "description": "Ton compte en banque ne tombe pas juste et il faut refaire tous les calculs du mois.",
   "choices": [
    {
     "name": "Sortir ta calculatrice",
     "description": "Avec ta calculatrice, tes comptes sont faits en dix minutes.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Calculatrice",
     "usedUp": false
    },
    {
     "name": "Calculer à la main",
     "description": "Tu y passes des heures et tu te trompes plusieurs fois.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "leisure",
       -3
      ]
     ]
    }
   ]
  },
  {
   "title": "Contrôle dans le tram",
   "description": "Ton abonnement de transport a expiré et un contrôleur monte dans le tram.",
   "choices": [
    {
     "name": "Payer l'amende",
     "description": "Tu payes, tu renouvelles ton abonnement et c'est réglé.",
     "explanation": "",
     "money": -50,
     "effects": []
    },
    {
     "name": "Contester l'amende",
     "description": "Lettres, formulaires, attente : tu y passes beaucoup de temps et d'énergie.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "leisure",
       -3
      ],
      [
       "methodology",
       -0.02
      ]
     ]
    }
   ]
  },
  {
   "title": "Coupure au doigt",
   "description": "Tu te coupes le doigt en cuisinant, et ça saigne beaucoup.",
   "choices": [
    {
     "name": "Ouvrir ta trousse à pharmacie",
     "description": "Désinfectant et pansement, c'est vite réglé.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Trousse à pharmacie",
     "usedUp": false
    },
    {
     "name": "Mettre un mouchoir autour",
     "description": "La coupure s'infecte et te gêne pour écrire pendant des jours.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.03
      ]
     ]
    }
   ]
  },
  {
   "title": "Coup de fatigue",
   "description": "Tes yeux se ferment tout seuls alors qu'il te reste du travail.",
   "choices": [
    {
     "name": "Te faire un café",
     "description": "Ta cafetière te remet d'aplomb.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Cafetière",
     "usedUp": false
    },
    {
     "name": "Lutter contre le sommeil",
     "description": "Tu avances au ralenti et tu fais des erreurs.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.03
      ]
     ]
    }
   ]
  },
  {
   "title": "Cuisine sale",
   "description": "La vaisselle s'entasse et la cuisine commence à sentir mauvais.",
   "choices": [
    {
     "name": "Sortir tes produits ménagers",
     "description": "Un grand ménage, et la cuisine brille.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Produits ménagers",
     "usedUp": true
    },
    {
     "name": "Laisser comme ça",
     "description": "L'odeur te suit partout et tu n'as plus envie de cuisiner.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "leisure",
       -3
      ],
      [
       "sleep",
       -0.02
      ]
     ]
    }
   ]
  },
  {
   "title": "Écran de téléphone cassé",
   "description": "Ton téléphone tombe par terre et l'écran se fissure en étoile.",
   "choices": [
    {
     "name": "Payer la réparation",
     "description": "Un réparateur change l'écran, ton téléphone est comme neuf.",
     "explanation": "",
     "money": -90,
     "effects": []
    },
    {
     "name": "Faire avec",
     "description": "Tu plisses les yeux sur l'écran fissuré et tu rates des messages.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "social",
       -3
      ],
      [
       "methodology",
       -0.02
      ]
     ]
    }
   ]
  },
  {
   "title": "Évier bouché",
   "description": "L'évier est bouché et l'eau ne s'écoule plus.",
   "choices": [
    {
     "name": "Payer un plombier",
     "description": "Le plombier débouche tout en un quart d'heure.",
     "explanation": "",
     "money": -60,
     "effects": []
    },
    {
     "name": "Le déboucher toi-même",
     "description": "Des heures les mains dans les tuyaux, et une odeur qui reste.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "leisure",
       -4
      ]
     ]
    }
   ]
  },
  {
   "title": "Facture plus tôt que prévu",
   "description": "Ta facture de téléphone arrive plus tôt que prévu, avec des frais de hors-forfait.",
   "choices": [
    {
     "name": "Payer la facture",
     "description": "Tu payes tout de suite et tu n'y penses plus.",
     "explanation": "",
     "money": -35,
     "effects": []
    },
    {
     "name": "Contester les frais",
     "description": "Des heures au téléphone avec le service client, et la peur d'être coupé.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "leisure",
       -3
      ],
      [
       "sleep",
       -0.03
      ]
     ]
    }
   ]
  },
  {
   "title": "Internet coupé",
   "description": "Ta connexion internet ne marche plus et le dépannage prend plusieurs jours.",
   "choices": [
    {
     "name": "Payer des données en plus",
     "description": "Tu partages la connexion de ton téléphone en attendant.",
     "explanation": "",
     "money": -20,
     "effects": []
    },
    {
     "name": "Attendre la réparation",
     "description": "Plusieurs jours sans internet : démarches en retard, séries en pause.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.02
      ],
      [
       "leisure",
       -2
      ]
     ]
    }
   ]
  },
  {
   "title": "Frais bancaires",
   "description": "Ta banque te prélève des frais pour une carte que tu n'utilises pas.",
   "choices": [
    {
     "name": "Payer les frais",
     "description": "Tu payes les frais et tu passes à une offre gratuite.",
     "explanation": "",
     "money": -20,
     "effects": []
    },
    {
     "name": "Réclamer à la banque",
     "description": "Tu passes des heures au téléphone avec ta banque, sans réponse claire.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "leisure",
       -3
      ]
     ]
    }
   ]
  },
  {
   "title": "Frigo presque vide",
   "description": "Il ne reste que quelques restes dans le frigo et les courses ne sont pas avant plusieurs jours.",
   "choices": [
    {
     "name": "Ouvrir ton livre de recettes",
     "description": "Une recette avec trois fois rien, et c'est bon.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Livre de recettes",
     "usedUp": false
    },
    {
     "name": "Manger n'importe quoi",
     "description": "Biscuits et pâtes au beurre : tu manques d'énergie.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.03
      ],
      [
       "leisure",
       -2
      ]
     ]
    }
   ]
  },
  {
   "title": "Grève des transports",
   "description": "Plus aucun bus ni tram ne circule pour la semaine.",
   "choices": [
    {
     "name": "Prendre ton vélo",
     "description": "Tu pédales partout où tu dois aller, ça réveille.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Vélo",
     "usedUp": false
    },
    {
     "name": "Rester chez toi",
     "description": "Une semaine sans sortir : tu ne vois presque personne.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "social",
       -3
      ],
      [
       "leisure",
       -1
      ]
     ]
    }
   ]
  },
  {
   "title": "Gros rhume",
   "description": "Tu as le nez qui coule et mal à la tête.",
   "choices": [
    {
     "name": "Ouvrir ta trousse à pharmacie",
     "description": "Avec les bons médicaments, ça passe en deux jours.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Trousse à pharmacie",
     "usedUp": false
    },
    {
     "name": "Tenir sans rien",
     "description": "Tu traînes ton rhume pendant des jours.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.04
      ],
      [
       "leisure",
       -2
      ]
     ]
    }
   ]
  },
  {
   "title": "Impression du dossier",
   "description": "Tu dois rendre un dossier imprimé de 40 pages au prof et l'imprimante de la fac est en panne.",
   "choices": [
    {
     "name": "Payer la reprographie",
     "description": "Imprimé, relié, rendu à temps.",
     "explanation": "",
     "money": -12,
     "effects": []
    },
    {
     "name": "Le rendre par mail",
     "description": "Le prof voulait une version papier, et il te le fait remarquer.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.03
      ]
     ]
    }
   ]
  },
  {
   "title": "Livre introuvable",
   "description": "Tu as besoin d'un livre pour réviser, et la BU n'en a plus aucun exemplaire.",
   "choices": [
    {
     "name": "Prendre un de tes livres",
     "description": "Tu avais un livre sur le sujet, il fait l'affaire.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Livre",
     "usedUp": false
    },
    {
     "name": "Le lire par morceaux en ligne",
     "description": "Des extraits mal découpés : tu passes à côté de l'essentiel.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "knowledge",
       -2
      ]
     ]
    }
   ]
  },
  {
   "title": "Livre rendu en retard",
   "description": "La BU te réclame une amende pour un livre rendu avec trois semaines de retard.",
   "choices": [
    {
     "name": "Payer l'amende",
     "description": "Ton compte est débloqué, tu peux de nouveau emprunter.",
     "explanation": "",
     "money": -15,
     "effects": []
    },
    {
     "name": "Ignorer la relance",
     "description": "Ton compte est bloqué : plus aucun emprunt à la BU.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.03
      ]
     ]
    }
   ]
  },
  {
   "title": "Mal de dos",
   "description": "Une douleur au dos ne passe pas depuis plusieurs jours.",
   "choices": [
    {
     "name": "Payer un médecin",
     "description": "Il te donne les bons exercices, mais il faut avancer les frais.",
     "explanation": "",
     "money": -30,
     "effects": []
    },
    {
     "name": "Attendre",
     "description": "Le mal de dos te gêne pour dormir et pour travailler.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.04
      ],
      [
       "methodology",
       -0.02
      ]
     ]
    }
   ]
  },
  {
   "title": "Ordinateur d'un ami",
   "description": "Tu renverses ton verre sur l'ordinateur d'un ami.",
   "choices": [
    {
     "name": "Payer sa réparation",
     "description": "Tu payes la réparation, ton ami te remercie d'avoir assumé.",
     "explanation": "",
     "money": -80,
     "effects": []
    },
    {
     "name": "Ne rien proposer",
     "description": "Ton ami t'en veut et l'ambiance se refroidit.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "social",
       -6
      ]
     ]
    }
   ]
  },
  {
   "title": "Porte claquée",
   "description": "La porte claque derrière toi, et tes clés sont restées à l'intérieur.",
   "choices": [
    {
     "name": "Payer un serrurier",
     "description": "Le serrurier t'ouvre en cinq minutes, mais la facture est salée.",
     "explanation": "",
     "money": -80,
     "effects": []
    },
    {
     "name": "Attendre qu'on t'ouvre",
     "description": "Des heures dans l'escalier, puis une nuit sur le canapé d'un ami.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.04
      ],
      [
       "leisure",
       -2
      ]
     ]
    }
   ]
  },
  {
   "title": "Rage de dent",
   "description": "Une douleur à une dent t'empêche de penser à autre chose.",
   "choices": [
    {
     "name": "Payer le dentiste",
     "description": "Le dentiste te soigne, mais tu dois avancer une partie des frais.",
     "explanation": "",
     "money": -30,
     "effects": []
    },
    {
     "name": "Attendre que ça passe",
     "description": "La douleur revient sans cesse : tu dors mal et tu retiens peu de choses.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.05
      ],
      [
       "methodology",
       -0.02
      ]
     ]
    }
   ]
  },
  {
   "title": "Téléphone à plat",
   "description": "Ton téléphone ne tient plus la charge, et c'est lui qui te sert de réveil.",
   "choices": [
    {
     "name": "Régler ton réveil",
     "description": "Ton vrai réveil sonne à l'heure, comme toujours.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Réveil",
     "usedUp": false
    },
    {
     "name": "Compter sur ta chance",
     "description": "Tu te réveilles en retard et tout ton programme est décalé.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.03
      ],
      [
       "leisure",
       -1
      ]
     ]
    }
   ]
  },
  {
   "title": "Travaux à la BU",
   "description": "Des travaux bruyants rendent la BU impossible pour travailler.",
   "choices": [
    {
     "name": "Mettre ton casque audio",
     "description": "Avec ton casque, tu travailles au calme.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Casque audio",
     "usedUp": false
    },
    {
     "name": "Faire avec",
     "description": "Tu relis trois fois la même page sans rien retenir.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.03
      ]
     ]
    }
   ]
  },
  {
   "title": "Virus sur l'ordinateur",
   "description": "Des fenêtres s'ouvrent toutes seules et ton ordinateur rame.",
   "choices": [
    {
     "name": "Lancer ton antivirus",
     "description": "Ton antivirus nettoie tout en une analyse.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Antivirus",
     "usedUp": false
    },
    {
     "name": "Faire avec",
     "description": "Tu perds du temps à chaque plantage, et parfois ton travail.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "methodology",
       -0.03
      ],
      [
       "leisure",
       -1
      ]
     ]
    }
   ]
  },
  {
   "title": "Voisins bruyants",
   "description": "Les voisins font du bruit tard tous les jours de la semaine.",
   "choices": [
    {
     "name": "Te protéger du bruit",
     "description": "Plus un bruit, tu dors enfin.",
     "explanation": "",
     "money": 0,
     "effects": [],
     "item": "Bouchons d'oreilles",
     "usedUp": true
    },
    {
     "name": "Supporter le bruit",
     "description": "Tu dors mal toute la semaine.",
     "explanation": "",
     "money": 0,
     "effects": [
      [
       "sleep",
       -0.06
      ]
     ]
    }
   ]
  }
 ],
 "items": [
  {
   "name": "Bouchons d'oreilles",
   "price": 3.0,
   "monthly": 0.0,
   "effects": [
    [
     "sleep",
     0.1
    ]
   ],
   "max": 3,
   "usefulInEvents": true,
   "icon": "assets/items/earplugs_icon.png"
  },
  {
   "name": "Surligneur",
   "price": 8.0,
   "monthly": 0.0,
   "effects": [
    [
     "methodology",
     0.05
    ]
   ],
   "max": 3,
   "usefulInEvents": false,
   "icon": "assets/items/highlighter_icon.png"
  },
  {
   "name": "Produits ménagers",
   "price": 10.0,
   "monthly": 0.0,
   "effects": [
    [
     "sleep",
     0.05
    ]
   ],
   "max": 3,
   "usefulInEvents": true,
   "icon": "assets/items/cleaning_products_icon.png"
  },
  {
   "name": "Ticket de cinéma",
   "price": 12.0,
   "monthly": 0.0,
   "effects": [
    [
     "leisure",
     3
    ],
    [
     "social",
     3
    ]
   ],
   "max": 3,
   "usefulInEvents": true,
   "icon": "assets/items/ticket_icon.png"
  },
  {
   "name": "Réveil",
   "price": 15.0,
   "monthly": 0.0,
   "effects": [
    [
     "attendance",
     0.2
    ],
    [
     "sleep",
     -0.1
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/alarm_clock_icon.png"
  },
  {
   "name": "Ballon",
   "price": 15.0,
   "monthly": 0.0,
   "effects": [
    [
     "leisure",
     3
    ]
   ],
   "max": 3,
   "usefulInEvents": false,
   "icon": "assets/items/ball_icon.png"
  },
  {
   "name": "Livre de recettes",
   "price": 15.0,
   "monthly": 0.0,
   "effects": [
    [
     "social",
     2
    ],
    [
     "sleep",
     0.05
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/cookbook_icon.png"
  },
  {
   "name": "Trousse à pharmacie",
   "price": 15.0,
   "monthly": 0.0,
   "effects": [
    [
     "sleep",
     0.1
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/first_aid_kit_icon.png"
  },
  {
   "name": "Livre",
   "price": 20.0,
   "monthly": 0.0,
   "effects": [
    [
     "knowledge",
     3
    ]
   ],
   "max": 3,
   "usefulInEvents": true,
   "icon": "assets/items/book_icon.png"
  },
  {
   "name": "Assistant IA",
   "price": 20.0,
   "monthly": 20.0,
   "effects": [
    [
     "knowledge",
     10
    ],
    [
     "methodology",
     0.15
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/ai_assistant_icon.png"
  },
  {
   "name": "Plaid",
   "price": 25.0,
   "monthly": 0.0,
   "effects": [
    [
     "sleep",
     0.1
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/blanket_icon.png"
  },
  {
   "name": "Calculatrice",
   "price": 25.0,
   "monthly": 0.0,
   "effects": [
    [
     "knowledge",
     5
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/calculator_icon.png"
  },
  {
   "name": "Antivirus",
   "price": 30.0,
   "monthly": 0.0,
   "effects": [
    [
     "methodology",
     0.05
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/antivirus_icon.png"
  },
  {
   "name": "Oreiller",
   "price": 30.0,
   "monthly": 0.0,
   "effects": [
    [
     "sleep",
     0.15
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/pillow_icon.png"
  },
  {
   "name": "Lampe de bureau",
   "price": 35.0,
   "monthly": 0.0,
   "effects": [
    [
     "methodology",
     0.1
    ],
    [
     "sleep",
     -0.05
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/desk_lamp_icon.png"
  },
  {
   "name": "Cafetière",
   "price": 60.0,
   "monthly": 0.0,
   "effects": [
    [
     "attendance",
     0.1
    ],
    [
     "sleep",
     -0.1
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/coffee_maker_icon.png"
  },
  {
   "name": "Baskets de running",
   "price": 60.0,
   "monthly": 0.0,
   "effects": [
    [
     "sleep",
     0.05
    ],
    [
     "leisure",
     2
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/running_shoes_icon.png"
  },
  {
   "name": "Casque audio",
   "price": 120.0,
   "monthly": 0.0,
   "effects": [
    [
     "methodology",
     0.1
    ],
    [
     "leisure",
     4
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/headphones_icon.png"
  },
  {
   "name": "Vélo",
   "price": 150.0,
   "monthly": 0.0,
   "effects": [
    [
     "attendance",
     0.15
    ],
    [
     "sleep",
     0.05
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/bike_icon.png"
  },
  {
   "name": "Appareil photo",
   "price": 150.0,
   "monthly": 0.0,
   "effects": [
    [
     "leisure",
     6
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/camera_icon.png"
  },
  {
   "name": "Guitare",
   "price": 150.0,
   "monthly": 0.0,
   "effects": [
    [
     "leisure",
     6
    ],
    [
     "social",
     2
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/guitar_icon.png"
  },
  {
   "name": "Trottinette",
   "price": 200.0,
   "monthly": 0.0,
   "effects": [
    [
     "attendance",
     0.15
    ],
    [
     "leisure",
     2
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/scooter_icon.png"
  },
  {
   "name": "Tablette",
   "price": 300.0,
   "monthly": 0.0,
   "effects": [
    [
     "knowledge",
     6
    ]
   ],
   "max": 1,
   "usefulInEvents": true,
   "icon": "assets/items/tablet_icon.png"
  },
  {
   "name": "Console de jeu",
   "price": 350.0,
   "monthly": 0.0,
   "effects": [
    [
     "leisure",
     10
    ],
    [
     "attendance",
     -0.1
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/game_console_icon.png"
  },
  {
   "name": "Ordinateur",
   "price": 500.0,
   "monthly": 0.0,
   "effects": [
    [
     "knowledge",
     4
    ],
    [
     "methodology",
     0.2
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/laptop_icon.png"
  },
  {
   "name": "Smartphone",
   "price": 600.0,
   "monthly": 0.0,
   "effects": [
    [
     "social",
     8
    ],
    [
     "methodology",
     -0.1
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/smartphone_icon.png"
  },
  {
   "name": "Voiture",
   "price": 34600.0,
   "monthly": 0.0,
   "effects": [
    [
     "sleep",
     0.2
    ],
    [
     "social",
     2
    ]
   ],
   "max": 1,
   "usefulInEvents": false,
   "icon": "assets/items/car_icon.png"
  }
 ]
};
