# Étude du jeu par l'IA qui apprend — Réserve naturelle

Chaque IA commence avec **50 d'argent** (option --argent), comme les IA difficiles du jeu.

2775 parties sur 2775 jouées, 698 min de calcul. Fin de partie en moyenne au jour 13.2.
Étude reprise : 128 parties et 38 min des sessions précédentes, soit 2903 parties en tout ; les tableaux comptent toutes les sessions.
Record : victoire au jour 9 (122 de réputation, graine 80544570).
IA bloquées : 74 joueurs sur 11612 finissent à 0 de réputation, 115 sans aucun animal.
Rattrapage : le premier au soir du jour 4 gagne 27 % des parties, celui du jour 6 40 % (25 % si la tête ne comptait pas) ; écart moyen de 78 points entre premier et dernier à la fin.

**Comment lire les tableaux** : « Victoires avec » est le taux de victoire des joueurs qui avaient cet élément en fin de partie, « sans » celui des autres. Un écart positif veut dire que l'élément accompagne la victoire, sans le prouver : un joueur qui gagne a aussi plus d'ouvriers, de bâtiments et d'animaux. « ≈ » signale un écart trop faible pour conclure, compte tenu du nombre de parties.

## En bref : forts et faibles

Écart de victoires en points, seulement quand il est significatif, et hors éléments presque absents ou présents chez presque tous. Les bâtiments et les améliorations communes sont faussés : un joueur qui dure en a davantage.

- **Traits** : forts : Débrouillard (+4), Bon élève (+3), Endurant (+2), Rapide (+2) ; faibles : Casanier (-4), Paresseux (-2), Rabat-joie (-2), Maladroit (-2), Peureux (-2).
- **Métiers** : forts : Marchand (+7), Mineur (+4), Animateur (+3), Lobbyiste (+3), DRH (+2) ; faibles : Journaliste (-2), Formateur (-2), Bûcheron (-2).
- **Améliorations** : forts : Négociateur (+8), Seconde spécialité : Guichet (+2), Révélation (+2), Seconde spécialité : Extraction de bois (+2) ; faibles : Devenir Animalier (-2).
- **Cartes** : forts : Portes ouvertes (+16), Accusation (Journaliste) (+16), Agence d'intérim (+15), Cabinet de recrutement (+12), Recrutement express (+8) ; faibles : Heures sup (-7), Contremaître joué (Cadence) (-6), Journée de carte cédée (+4) (-4), Promotion (-4), Formateur joué (Stage de remise à niveau) (-3).
- **Animaux** : forts : Loutre cendrée (+26), Guépard (+23), Loutre d'Europe (+22), Paon bleu (+21), Capybara (+21) ; faibles : Grue couronnée (-5), Phoque gris (-5), Tapir de Baird (-5), Salamandre géante (-3), Loutre à joues blanches (-3).
- **Bâtiments** : forts : Bassin profond (+29), Grand arbre (+22), Rocher d'observation (+21), Local d'entretien (+20), Bureau des acquisitions (+20) ; faibles : aucun net.
- **Bonus de nuit** : forts : Semaine des Amériques (Attractivité des animaux d'Amérique ×1,5) (+6), Journée de l'océan (Attractivité des animaux aquatiques ×1,5) (+6), Semaine de l'Afrique (Attractivité des animaux d'Afrique ×1,4) (+5), Campagne d'affichage (+20 % de visiteurs le soir) (+5), Lampes de mineur (+40 % d'extraction d'or) (+4) ; faibles : aucun net.

## Classement des stratégies (phase finale)

| Stratégie | Parties | Victoires | Jour moyen de victoire | Réputation moyenne |
|---|---|---|---|---|
| Apprise 3 | 28 | 54 % | 13.7 | 113 |
| Rush or | 28 | 50 % | 12.8 | 110 |
| Ancienne IA | 26 | 46 % | 12.3 | 104 |
| Apprise 1 | 27 | 41 % | 13.5 | 108 |
| Rush or + route | 28 | 32 % | 13.1 | 108 |
| Cartes | 28 | 32 % | 13.1 | 83 |
| Apprise 4 | 27 | 30 % | 12.5 | 106 |
| Apprise 2 | 27 | 30 % | 12.4 | 98 |
| Spectacle | 27 | 30 % | 12.3 | 100 |
| Marché | 27 | 26 % | 14.1 | 86 |
| Asie | 27 | 26 % | 12.7 | 94 |
| Afrique | 27 | 26 % | 13.0 | 78 |
| Camp amélioré | 27 | 26 % | 12.9 | 92 |
| Sans intendance | 27 | 26 % | 13.1 | 84 |
| Sans agrandir | 27 | 26 % | 12.7 | 93 |
| Équilibrée | 28 | 25 % | 13.7 | 89 |
| Fast expand | 27 | 22 % | 13.2 | 90 |
| Aquatiques | 27 | 22 % | 14.2 | 88 |
| Aériens | 27 | 22 % | 12.8 | 91 |
| Même type | 27 | 22 % | 12.2 | 86 |
| Lobbying | 27 | 22 % | 15.0 | 96 |
| Grand parc | 27 | 22 % | 14.2 | 91 |
| Haut de gamme | 27 | 22 % | 14.3 | 82 |
| Parc évolutif | 27 | 22 % | 13.8 | 83 |
| Herbivores | 27 | 19 % | 12.2 | 79 |
| Amérique | 27 | 19 % | 14.8 | 81 |
| Affinités | 27 | 19 % | 14.6 | 90 |
| Ouverture éclair | 27 | 19 % | 12.4 | 67 |
| Petits contrats | 27 | 15 % | 15.0 | 94 |
| Europe | 27 | 15 % | 13.0 | 78 |
| Formateur | 27 | 11 % | 13.7 | 81 |
| Prédateurs | 27 | 11 % | 14.3 | 82 |
| Spécialisation | 28 | 11 % | 13.7 | 79 |
| Grand camp | 28 | 11 % | 12.3 | 90 |

## Niveaux d'IA mesurés en finale

Installés dans le jeu (finale de 231 parties).

| Niveau | Victoires en finale | Réputation moyenne | Stratégies |
|---|---|---|---|
| Facile | 11 % | 83 | Formateur, Prédateurs, Spécialisation, Grand camp |
| Moyen | 23 % | 90 | Équilibrée, Fast expand, Aquatiques, Aériens |
| Difficile | 48 % | 109 | Apprise 3, Rush or, Ancienne IA, Apprise 1 |

## Stratégies apprises

| Génération | Victoires de la meilleure | Ses parties | Jour moyen | Réputation | Moyenne de la population |
|---|---|---|---|---|---|
| 1 | 67 % | 6 | 13.8 | 110 | 25 % |
| 4 | 46 % | 24 | 13.3 | 109 | 28 % |
| 7 | 42 % | 12 | 12.6 | 114 | 30 % |
| 10 | 47 % | 60 | 13.6 | 107 | 27 % |
| 13 | 50 % | 24 | 12.6 | 116 | 27 % |
| 16 | 45 % | 60 | 12.7 | 108 | 29 % |
| 19 | 50 % | 12 | 12.7 | 111 | 27 % |
| 22 | 39 % | 132 | 13.0 | 106 | 26 % |
| 25 | 54 % | 24 | 12.8 | 110 | 29 % |
| 28 | 50 % | 12 | 12.2 | 103 | 29 % |
| 31 | 43 % | 60 | 12.3 | 108 | 25 % |
| 34 | 67 % | 12 | 12.4 | 124 | 28 % |
| 37 | 44 % | 48 | 13.3 | 112 | 27 % |
| 40 | 67 % | 12 | 12.8 | 117 | 28 % |
| 43 | 40 % | 120 | 13.1 | 107 | 28 % |
| 46 | 39 % | 36 | 12.9 | 109 | 28 % |
| 49 | 50 % | 12 | 13.0 | 119 | 26 % |
| 52 | 39 % | 84 | 13.1 | 105 | 25 % |
| 55 | 40 % | 120 | 13.3 | 106 | 27 % |
| 58 | 58 % | 12 | 13.7 | 119 | 29 % |

1. parc grand, palier 2.0, réserve 8, lobby 0, camp 2, contrats 4, marche, rush_or, affinite, specialisation, fast_expand, sans adaptatif, meme_type, eclair, aquatique
2. parc grand, palier 2.3, réserve 0, lobby 0, camp 1, contrats 3, marche, rush_or, affinite, specialisation, route_mine, meme_type, plan_jour, plafond_chantiers
3. parc grand, palier 2.0, réserve 1, lobby 0, camp 1, contrats 4, marche, rush_or, specialisation, fast_expand, eclair, plancher_cession
4. parc grand, palier 2.0, réserve 1, lobby 0, camp 1, contrats 4, marche, rush_or, affinite, specialisation, fast_expand, meme_type, eclair

Réglages retenus par les 8 meilleures : marche 6/8, rush_or 8/8, formation 0/8, cartes 0/8, spectacle 0/8, affinite 6/8, boutique 7/8, mine 1/8, specialisation 8/8, fast_expand 4/8, route_mine 2/8, adaptatif 7/8, agrandir 6/8, meme_type 7/8, intendance 0/8, eclair 7/8, plan_jour 2/8, plafond_chantiers 1/8, plancher_cession 1/8.

**Métiers, des plus recherchés aux plus évités par les IA qui gagnent** : Animateur +1.0, Guichetier +0.9, Vendeur de souvenirs +0.8, Porteur +0.4, Lobbyiste +0.4, Contremaître +0.4, Animalier +0.2, Mineur +0.2, Intendant de parc +0.2, Agent d'entretien +0.2, Apprenti +0.1, Architecte +0.0, Cantonnier +0.0, Marchand +0.0, DRH -0.0, Manœuvre -0.1, Journaliste -0.1, Formateur -0.2, Bûcheron -0.3, Maçon -0.5, Soigneur -0.5, Charpentier -2.0.

**Traits, des plus recherchés aux plus évités par les IA qui gagnent** : Distrait +0.9, Têtu +0.8, Lent +0.5, Peureux +0.3, Endurant +0.2, Économe +0.1, Maladroit +0.1, Gourmand +0.0, Costaud -0.1, Col blanc -0.2, Bon élève -0.3, Débrouillard -0.3, Matinal -0.5, Rabat-joie -0.5, Rapide -0.5, Charismatique -0.6, Polyvalent -0.7, Paresseux -1.0, Naturaliste -1.1, Casanier -1.2.

**Animaux, des plus recherchés aux plus évités par les IA qui gagnent** : Carpe koï +1.9, Ocelot +1.5, Yak +1.2, Léopard des neiges +0.9, Loutre à joues blanches +0.7, Paon bleu +0.6, Aigle royal +0.4, Hippopotame +0.4, Phoque gris +0.4, Alligator américain +0.3, Capybara +0.3, Puma +0.3, Tapir de Baird +0.2, Guépard +0.1, Faucon pèlerin +0.1, Loup gris +0.1, Loutre d'Europe +0.1, Pygargue à tête blanche +0.0, Zèbre +0.0, Mésange charbonnière +0.0, Dauphin rose de l'Amazone +0.0, Cerf élaphe +0.0, Manchot du Cap -0.0, Tigre du Bengale -0.0, Bison d'Europe -0.0, Ara rouge -0.1, Grue couronnée -0.1, Panda géant -0.1, Loutre cendrée -0.2, Lynx boréal -0.3, Calao bicorne -0.3, Lion -0.4, Hyène tachetée -0.4, Salamandre géante -0.4, Grue du Japon -0.4, Bouquetin des Alpes -0.4, Girafe -0.7, Jaguar -0.8, Bison d'Amérique -1.0, Messager sagittaire -1.2.

**Cartes, des plus recherchés aux plus évités par les IA qui gagnent** : Rupture de contrat +0.2, Heures sup +0.2, Prime +0.2, Portes ouvertes +0.1, Promotion -0.0, Recrutement express -0.2, Formation express -0.5, Livraison -0.8.

**Améliorations, des plus recherchés aux plus évités par les IA qui gagnent** : Maîtrise +1.1, Seconde spécialité +0.7, Scie affûtée +0.4, Négociateur +0.3, Pédagogue +0.2, Réseau +0.2, Fidélité +0.2, Chasseur de têtes +0.1, Révélation +0.1, Remise en question +0.1, Expérience +0.0, Brouette -0.0, Visionnaire -0.3, Pied léger -0.9.

## Traits des ouvriers

Joueurs ayant au moins un ouvrier avec ce trait. Défauts et qualités sont tirés au draft, mais l'IA choisit ses cartes : les traits les plus visibles sont en partie évités.

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Débrouillard | 7741 | 26 % | 23 % | +4 pts | 95 | 91 |
| Bon élève | 7868 | 26 % | 23 % | +3 pts | 95 | 91 |
| Endurant | 8060 | 26 % | 24 % | +2 pts | 94 | 92 |
| Rapide | 7927 | 26 % | 24 % | +2 pts | 94 | 92 |
| Économe | 8019 | 25 % | 24 % | ≈ +1 pts | 94 | 92 |
| Polyvalent | 7772 | 25 % | 24 % | ≈ +1 pts | 94 | 92 |
| Matinal | 7897 | 25 % | 25 % | ≈ +1 pts | 94 | 92 |
| Col blanc | 1492 | 25 % | 25 % | ≈ +1 pts | 95 | 93 |
| Costaud | 7933 | 25 % | 25 % | ≈ +1 pts | 94 | 93 |
| Charismatique | 7696 | 25 % | 25 % | ≈ +0 pts | 95 | 92 |
| Têtu | 5180 | 25 % | 25 % | ≈ +0 pts | 94 | 93 |
| Distrait | 5825 | 25 % | 25 % | ≈ -1 pts | 93 | 94 |
| Naturaliste | 7427 | 25 % | 26 % | ≈ -1 pts | 94 | 94 |
| Gourmand | 4439 | 24 % | 25 % | ≈ -1 pts | 92 | 94 |
| Lent | 5116 | 24 % | 26 % | ≈ -1 pts | 92 | 95 |
| Peureux | 4864 | 24 % | 26 % | -2 pts | 92 | 95 |
| Maladroit | 4449 | 24 % | 26 % | -2 pts | 93 | 94 |
| Rabat-joie | 3849 | 24 % | 26 % | -2 pts | 91 | 95 |
| Paresseux | 4162 | 23 % | 26 % | -2 pts | 92 | 95 |
| Casanier | 3851 | 22 % | 26 % | -4 pts | 90 | 95 |

## Métiers

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Marchand | 2580 | 30 % | 23 % | +7 pts | 100 | 92 |
| Mineur | 7176 | 26 % | 23 % | +4 pts | 96 | 90 |
| Apprenti | 306 | 28 % | 25 % | ≈ +4 pts | 95 | 94 |
| Animateur | 2683 | 27 % | 24 % | +3 pts | 99 | 92 |
| Lobbyiste | 2704 | 27 % | 24 % | +3 pts | 100 | 92 |
| DRH | 2271 | 27 % | 25 % | +2 pts | 95 | 93 |
| Vendeur de souvenirs | 2450 | 27 % | 25 % | +2 pts | 97 | 93 |
| Intendant de parc | 1826 | 27 % | 25 % | ≈ +2 pts | 96 | 93 |
| Guichetier | 6521 | 25 % | 25 % | ≈ +1 pts | 93 | 95 |
| Contremaître | 2724 | 25 % | 25 % | ≈ +0 pts | 95 | 93 |
| Maçon | 4472 | 25 % | 25 % | ≈ +0 pts | 92 | 94 |
| Soigneur | 7776 | 25 % | 25 % | ≈ +0 pts | 94 | 93 |
| Cantonnier | 8030 | 25 % | 25 % | ≈ +0 pts | 94 | 93 |
| Agent d'entretien | 5180 | 25 % | 25 % | ≈ -1 pts | 92 | 95 |
| Porteur | 6224 | 25 % | 26 % | ≈ -1 pts | 93 | 94 |
| Architecte | 2211 | 24 % | 25 % | ≈ -1 pts | 94 | 93 |
| Animalier | 6104 | 24 % | 26 % | ≈ -1 pts | 93 | 95 |
| Charpentier | 4388 | 24 % | 26 % | ≈ -1 pts | 93 | 94 |
| Bûcheron | 4831 | 24 % | 26 % | -2 pts | 92 | 95 |
| Formateur | 2277 | 23 % | 25 % | -2 pts | 94 | 94 |
| Journaliste | 2335 | 23 % | 25 % | -2 pts | 90 | 95 |
| Manœuvre | 347 | 22 % | 25 % | ≈ -3 pts | 91 | 94 |

## Améliorations

Choisies 25 % du temps au hasard pendant l'apprentissage, pour que toutes soient essayées.

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Négociateur | 669 | 32 % | 25 % | +8 pts | 100 | 93 |
| Seconde spécialité : Guichet | 3534 | 27 % | 24 % | +2 pts | 96 | 93 |
| Révélation | 9218 | 25 % | 23 % | +2 pts | 94 | 91 |
| Maîtrise | 11590 | 25 % | 23 % | ≈ +2 pts | 94 | 85 |
| Remise en question | 11504 | 25 % | 23 % | ≈ +2 pts | 94 | 93 |
| Seconde spécialité : Extraction de bois | 3674 | 26 % | 24 % | +2 pts | 95 | 93 |
| Expérience | 9464 | 25 % | 24 % | ≈ +2 pts | 94 | 90 |
| Fidélité | 8931 | 25 % | 24 % | ≈ +2 pts | 94 | 91 |
| Seconde spécialité : Extraction de pierre | 3393 | 26 % | 25 % | ≈ +1 pts | 94 | 93 |
| Seconde spécialité : Construction en pierre | 3663 | 26 % | 25 % | ≈ +1 pts | 95 | 93 |
| Seconde spécialité : Clôtures d'enclos | 3214 | 26 % | 25 % | ≈ +1 pts | 95 | 93 |
| Devenir Agent d'entretien | 754 | 26 % | 25 % | ≈ +1 pts | 93 | 94 |
| Réseau | 907 | 26 % | 25 % | ≈ +1 pts | 101 | 93 |
| Seconde spécialité : Construction en bois | 3627 | 25 % | 25 % | ≈ +1 pts | 94 | 93 |
| Pédagogue | 133 | 25 % | 25 % | ≈ +0 pts | 92 | 94 |
| Seconde spécialité : Routes | 3476 | 25 % | 25 % | ≈ +0 pts | 94 | 94 |
| Brouette | 2949 | 25 % | 25 % | ≈ +0 pts | 94 | 94 |
| Pied léger | 8283 | 25 % | 25 % | ≈ +0 pts | 94 | 93 |
| Chasseur de têtes | 550 | 24 % | 25 % | ≈ -1 pts | 93 | 94 |
| Devenir Maçon | 702 | 24 % | 25 % | ≈ -1 pts | 92 | 94 |
| Devenir Soigneur | 1220 | 24 % | 25 % | ≈ -1 pts | 93 | 94 |
| Devenir Cantonnier | 1212 | 24 % | 25 % | ≈ -1 pts | 93 | 94 |
| Devenir Bûcheron | 739 | 24 % | 25 % | ≈ -1 pts | 92 | 94 |
| Devenir Mineur | 922 | 24 % | 25 % | ≈ -1 pts | 93 | 94 |
| Scie affûtée | 2139 | 24 % | 25 % | ≈ -2 pts | 93 | 94 |
| Devenir Porteur | 911 | 23 % | 25 % | ≈ -2 pts | 92 | 94 |
| Devenir Charpentier | 924 | 23 % | 25 % | ≈ -2 pts | 93 | 94 |
| Devenir Animalier | 1566 | 23 % | 25 % | -2 pts | 91 | 94 |
| Devenir Guichetier | 932 | 23 % | 25 % | ≈ -3 pts | 90 | 94 |

## Bâtiments

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Bassin profond | 444 | 53 % | 24 % | +29 pts | 117 | 93 |
| Cuisine des animaux | 11496 | 25 % | 0 % | +25 pts | 94 | 10 |
| Entrepôt | 11608 | 25 % | 0 % | ≈ +25 pts | 94 | 76 |
| Entrée du zoo | 11611 | 25 % | 0 % | ≈ +25 pts | 94 | 42 |
| Abri chauffé | 125 | 48 % | 25 % | +23 pts | 113 | 93 |
| Grand arbre | 1591 | 44 % | 22 % | +22 pts | 112 | 91 |
| Rocher d'observation | 1939 | 42 % | 22 % | +21 pts | 111 | 90 |
| Local d'entretien | 11213 | 26 % | 5 % | +20 pts | 95 | 41 |
| Bureau des acquisitions | 865 | 43 % | 24 % | +20 pts | 112 | 92 |
| Kiosque d'animation | 10030 | 27 % | 12 % | +15 pts | 98 | 68 |
| Camp niveau 3 | 6956 | 31 % | 16 % | +15 pts | 102 | 82 |
| Intendance du parc | 8592 | 29 % | 14 % | +15 pts | 100 | 76 |
| Camp niveau 2 | 10581 | 26 % | 12 % | +14 pts | 96 | 71 |
| Snack | 9632 | 27 % | 15 % | +12 pts | 97 | 75 |
| Agence d'intérim | 3255 | 32 % | 22 % | +10 pts | 103 | 90 |
| Marché | 10249 | 26 % | 19 % | +7 pts | 95 | 85 |
| Mine d'or | 9831 | 26 % | 22 % | +4 pts | 95 | 87 |
| Cabinet de recrutement | 6466 | 27 % | 23 % | +4 pts | 96 | 90 |
| Maison du personnel | 11338 | 25 % | 23 % | ≈ +2 pts | 94 | 88 |
| Boutique de souvenirs | 6024 | 26 % | 24 % | +2 pts | 95 | 92 |

## Labels

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| certifie | 1671 | 29 % | 24 % | +5 pts | 99 | 93 |
| excellence | 90 | 29 % | 25 % | ≈ +4 pts | 104 | 94 |
| mecenat | 369 | 28 % | 25 % | ≈ +3 pts | 100 | 93 |

## Objectifs remplis

Joueurs ayant rempli cet objectif. Le taux de réussite est dans le tableau suivant.

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| 150 visiteurs en une journée | 343 | 69 % | 24 % | +45 pts | 131 | 92 |
| 1 animal rare installé | 171 | 62 % | 24 % | +38 pts | 122 | 93 |
| 3 espèces d'un même continent | 37 | 62 % | 25 % | +37 pts | 128 | 94 |
| 5 espèces installées | 13 | 62 % | 25 % | +37 pts | 137 | 94 |
| 2 animaux peu communs | 164 | 55 % | 25 % | +30 pts | 122 | 93 |
| 3 espèces d'un même type | 39 | 51 % | 25 % | +26 pts | 118 | 94 |
| Camp au niveau 3 avant le jour 10 | 546 | 45 % | 24 % | +21 pts | 111 | 93 |
| 4 points de publicité | 1362 | 34 % | 24 % | +11 pts | 110 | 91 |
| 11 collaborateurs | 518 | 34 % | 25 % | +9 pts | 106 | 93 |
| 2 collaborateurs au niveau 5 | 503 | 33 % | 25 % | +9 pts | 107 | 93 |
| 1 label obtenu | 355 | 33 % | 25 % | +8 pts | 102 | 93 |
| 3 cadres dans l'équipe | 947 | 32 % | 24 % | +8 pts | 103 | 93 |
| Enceinte de 350 cases | 1750 | 29 % | 24 % | +4 pts | 99 | 93 |
| Boutique, Kiosque et Snack | 1117 | 27 % | 25 % | +3 pts | 99 | 93 |

| Objectif | Parties où il est tiré | Joueurs qui l'ont rempli | Taux de réussite |
|---|---|---|---|
| 3 espèces d'un même continent | 628 | 37 | 1 % |
| 3 espèces d'un même type | 642 | 39 | 2 % |
| 1 animal rare installé | 577 | 171 | 7 % |
| 2 animaux peu communs | 659 | 164 | 6 % |
| 5 espèces installées | 651 | 13 | 0 % |
| Enceinte de 350 cases | 622 | 1750 | 70 % |
| 150 visiteurs en une journée | 620 | 343 | 14 % |
| 2 collaborateurs au niveau 5 | 626 | 503 | 20 % |
| 3 cadres dans l'équipe | 614 | 947 | 39 % |
| 11 collaborateurs | 589 | 518 | 22 % |
| Camp au niveau 3 avant le jour 10 | 621 | 546 | 22 % |
| Boutique, Kiosque et Snack | 618 | 1117 | 45 % |
| 4 points de publicité | 605 | 1362 | 56 % |
| 1 label obtenu | 637 | 355 | 14 % |

## Bonus de nuit

Joueurs ayant choisi ce bonus au moins une fois (le premier en influence choisit).

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Semaine des Amériques (Attractivité des animaux d'Amérique ×1,5) | 1058 | 31 % | 24 % | +6 pts | 103 | 93 |
| Journée de l'océan (Attractivité des animaux aquatiques ×1,5) | 880 | 31 % | 25 % | +6 pts | 103 | 93 |
| Semaine de l'Afrique (Attractivité des animaux d'Afrique ×1,4) | 999 | 30 % | 25 % | +5 pts | 102 | 93 |
| Campagne d'affichage (+20 % de visiteurs le soir) | 2431 | 29 % | 24 % | +5 pts | 102 | 92 |
| Lampes de mineur (+40 % d'extraction d'or) | 3337 | 28 % | 24 % | +4 pts | 100 | 91 |
| Semaine de l'Asie (Attractivité des animaux d'Asie ×1,5) | 1087 | 28 % | 25 % | +4 pts | 102 | 93 |
| Pioches renforcées (+30 % d'extraction de pierre) | 2804 | 27 % | 24 % | +2 pts | 97 | 92 |
| Semaine de l'Europe (Attractivité des animaux d'Europe ×1,4) | 959 | 27 % | 25 % | ≈ +2 pts | 103 | 93 |
| Festival des oiseaux (Attractivité des animaux aériens ×1,5) | 1260 | 27 % | 25 % | ≈ +2 pts | 101 | 93 |
| Scies neuves (+30 % d'extraction de bois) | 2836 | 26 % | 25 % | ≈ +2 pts | 97 | 92 |
| Échafaudages (+25 % de construction) | 2409 | 26 % | 25 % | ≈ +1 pts | 98 | 93 |
| Brouettes (+20 % de vitesse de déplacement) | 2152 | 26 % | 25 % | ≈ +1 pts | 98 | 93 |
| Engins de terrassement (+40 % d'aménagement du terrain) | 1150 | 25 % | 25 % | ≈ +0 pts | 96 | 93 |
| Carnet d'adresses (+50 % de lobbying) | 1957 | 24 % | 25 % | ≈ -2 pts | 96 | 93 |

## Taille du parc

Agrandissements terminés et surface de l'enceinte en fin de partie.

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Beauté du parc : 6 décorations et plus | 5533 | 34 % | 17 % | +17 pts | 106 | 82 |
| Parc de 450 cases et plus | 4284 | 33 % | 21 % | +12 pts | 102 | 89 |
| Parc agrandi 1 fois | 4268 | 31 % | 21 % | +10 pts | 100 | 90 |
| Parc agrandi 2 fois et plus | 873 | 32 % | 24 % | +8 pts | 104 | 93 |
| Beauté du parc : 1 à 5 décorations | 1837 | 19 % | 26 % | -7 pts | 88 | 95 |
| Parc de 250 à 449 cases | 6924 | 21 % | 30 % | -9 pts | 90 | 99 |
| Parc agrandi jamais | 6471 | 20 % | 31 % | -11 pts | 88 | 101 |
| Beauté du parc : aucune décoration | 4242 | 16 % | 30 % | -15 pts | 79 | 102 |
| Parc de moins de 250 cases | 404 | 8 % | 26 % | -17 pts | 76 | 94 |

## Cartes à usage unique et cadres joués

Joueurs ayant joué cette carte au moins une fois.

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Portes ouvertes | 3161 | 37 % | 21 % | +16 pts | 107 | 89 |
| Accusation (Journaliste) | 958 | 40 % | 24 % | +16 pts | 108 | 92 |
| Agence d'intérim | 1766 | 37 % | 23 % | +15 pts | 109 | 91 |
| Cabinet de recrutement | 4142 | 32 % | 21 % | +12 pts | 104 | 88 |
| Recrutement express | 5290 | 30 % | 21 % | +8 pts | 100 | 89 |
| Article de presse (Journaliste) | 1491 | 32 % | 24 % | +8 pts | 100 | 93 |
| Prime | 5151 | 28 % | 22 % | +6 pts | 98 | 90 |
| Livraison | 3231 | 27 % | 24 % | +3 pts | 97 | 92 |
| Formation express | 1964 | 27 % | 24 % | +3 pts | 96 | 93 |
| DRH joué (Mutation) | 1493 | 27 % | 25 % | ≈ +2 pts | 96 | 93 |
| Rupture de contrat | 5200 | 26 % | 24 % | +2 pts | 97 | 91 |
| Lobbyiste joué (Coup de fil) | 1611 | 26 % | 25 % | ≈ +1 pts | 99 | 93 |
| Animateur joué (Grand spectacle) | 1645 | 25 % | 25 % | ≈ +0 pts | 98 | 93 |
| Marchand joué (Négoce) | 215 | 25 % | 25 % | ≈ +0 pts | 88 | 94 |
| Architecte joué (Plan d'urgence) | 1130 | 25 % | 25 % | ≈ +0 pts | 94 | 94 |
| Formateur joué (Stage de remise à niveau) | 2325 | 23 % | 26 % | -3 pts | 93 | 94 |
| Promotion | 2874 | 22 % | 26 % | -4 pts | 92 | 94 |
| Journée de carte cédée (+4) | 3781 | 22 % | 26 % | -4 pts | 91 | 95 |
| Contremaître joué (Cadence) | 1656 | 20 % | 26 % | -6 pts | 91 | 94 |
| Heures sup | 4188 | 21 % | 27 % | -7 pts | 91 | 95 |
| Vendeur de souvenirs joué (Braderie) | 3 | 0 % | 25 % | ≈ -25 pts | 97 | 94 |

### Effet immédiat des cartes sur la réputation gagnée

Réputation gagnée le jour où la carte est jouée, comparée à la veille. La réputation monte naturellement chaque jour : à comparer d'une carte à l'autre plutôt qu'à zéro. « Tard » : à partir du jour 8.

| Carte | Coût | Jouée | Gain du jour | Veille | Écart | Tard : gain | Tard : veille | Tard : écart |
|---|---|---|---|---|---|---|---|---|
| Vendeur de souvenirs joué (Braderie) | — | 3 | 15.0 | 10.0 | +5.0 | 22.5 | 15.0 | +7.5 (2) |
| Recrutement express | 8 | 7481 | 12.6 | 9.1 | +3.5 | 15.9 | 11.8 | +4.1 (5371) |
| Animateur joué (Grand spectacle) | — | 3189 | 11.0 | 6.9 | +4.1 | 12.3 | 8.9 | +3.4 (2024) |
| Portes ouvertes | 14 | 3888 | 16.5 | 13.2 | +3.3 | 17.3 | 14.1 | +3.3 (3466) |
| Cabinet de recrutement | — | 8233 | 15.5 | 12.4 | +3.1 | 15.6 | 12.5 | +3.1 (8020) |
| Agence d'intérim | — | 3243 | 18.8 | 15.8 | +3.0 | 18.9 | 15.9 | +3.0 (3210) |
| Article de presse (Journaliste) | — | 1974 | 16.2 | 13.8 | +2.4 | 17.0 | 14.5 | +2.4 (1851) |
| Accusation (Journaliste) | — | 1287 | 19.5 | 17.1 | +2.4 | 19.7 | 17.3 | +2.4 (1275) |
| Prime | 10 | 7021 | 11.4 | 9.3 | +2.1 | 13.8 | 11.5 | +2.3 (5299) |
| Formation express | 14 | 2176 | 12.1 | 10.0 | +2.1 | 13.9 | 11.7 | +2.2 (1768) |
| DRH joué (Mutation) | — | 2636 | 11.2 | 9.1 | +2.2 | 13.1 | 11.2 | +1.9 (1917) |
| Heures sup | 8 | 5425 | 9.9 | 8.2 | +1.7 | 12.1 | 10.3 | +1.8 (4101) |
| Rupture de contrat | 3 | 7031 | 11.2 | 9.5 | +1.7 | 12.4 | 11.0 | +1.5 (5660) |
| Contremaître joué (Cadence) | — | 4175 | 7.1 | 6.3 | +0.8 | 12.3 | 11.2 | +1.1 (2170) |
| Architecte joué (Plan d'urgence) | — | 1962 | 7.3 | 6.8 | +0.6 | 13.3 | 12.2 | +1.1 (988) |
| Formateur joué (Stage de remise à niveau) | — | 8097 | 7.6 | 6.8 | +0.9 | 12.3 | 11.3 | +1.0 (4488) |
| Livraison | 15 | 4079 | 10.0 | 9.0 | +1.0 | 12.2 | 11.3 | +0.9 (3035) |
| Lobbyiste joué (Coup de fil) | — | 2781 | 9.4 | 8.7 | +0.7 | 12.8 | 11.9 | +0.8 (1826) |
| Journée de carte cédée (+4) | — | 5688 | 2.9 | 2.4 | +0.6 | 9.2 | 8.4 | +0.8 (1207) |
| Promotion | 8 | 3505 | 9.5 | 8.8 | +0.7 | 11.5 | 11.0 | +0.5 (2650) |
| Marchand joué (Négoce) | — | 252 | 7.8 | 7.9 | -0.1 | 10.1 | 10.5 | -0.4 (174) |

## Animaux

Taux d'achat : achats par nuit passée au marché. Un rare est naturellement moins acheté : il coûte très cher.

| Espèce | Continent | Rareté | Nuits au marché | Achats | Taux d'achat | Jour moyen d'achat | Installée | Victoires avec | Écart |
|---|---|---|---|---|---|---|---|---|---|
| Ocelot | Amérique | Commun | 1305 | 941 | 72 % | 4.2 | 897 | 27 % | +2 pts |
| Cerf élaphe | Europe | Commun | 1370 | 896 | 65 % | 4.4 | 843 | 24 % | -1 pts |
| Mésange charbonnière | Europe | Commun | 1364 | 878 | 64 % | 4.3 | 835 | 27 % | +2 pts |
| Zèbre | Afrique | Commun | 1444 | 911 | 63 % | 4.5 | 865 | 28 % | +3 pts |
| Yak | Asie | Commun | 1503 | 908 | 60 % | 4.4 | 848 | 24 % | -1 pts |
| Bison d'Amérique | Amérique | Commun | 1574 | 910 | 58 % | 4.5 | 866 | 26 % | +1 pts |
| Hyène tachetée | Afrique | Commun | 1671 | 944 | 56 % | 4.5 | 887 | 26 % | +1 pts |
| Faucon pèlerin | Europe | Commun | 1751 | 921 | 53 % | 4.5 | 847 | 24 % | -1 pts |
| Messager sagittaire | Afrique | Commun | 1794 | 881 | 49 % | 4.9 | 834 | 30 % | +5 pts |
| Bouquetin des Alpes | Europe | Commun | 1944 | 887 | 46 % | 4.7 | 817 | 25 % | +1 pts |
| Grue du Japon | Asie | Commun | 2494 | 881 | 35 % | 4.2 | 820 | 25 % | +0 pts |
| Calao bicorne | Asie | Commun | 2606 | 850 | 33 % | 4.4 | 778 | 23 % | -2 pts |
| Tapir de Baird | Amérique | Commun | 2595 | 823 | 32 % | 4.3 | 737 | 21 % | -5 pts |
| Ara rouge | Amérique | Commun | 2772 | 780 | 28 % | 4.2 | 711 | 23 % | -2 pts |
| Loutre à joues blanches | Afrique | Commun | 2757 | 746 | 27 % | 4.1 | 686 | 22 % | -3 pts |
| Carpe koï | Asie | Commun | 2636 | 691 | 26 % | 3.5 | 650 | 24 % | -1 pts |
| Guépard | Afrique | Peu commun | 3271 | 827 | 25 % | 5.9 | 738 | 46 % | +23 pts |
| Grue couronnée | Afrique | Commun | 3307 | 716 | 22 % | 3.8 | 638 | 20 % | -5 pts |
| Salamandre géante | Asie | Commun | 3094 | 643 | 21 % | 3.6 | 586 | 22 % | -3 pts |
| Paon bleu | Asie | Peu commun | 3946 | 769 | 19 % | 5.8 | 664 | 45 % | +21 pts |
| Puma | Amérique | Peu commun | 4004 | 740 | 18 % | 6.0 | 599 | 41 % | +17 pts |
| Capybara | Amérique | Peu commun | 4107 | 656 | 16 % | 5.1 | 566 | 45 % | +21 pts |
| Girafe | Afrique | Peu commun | 4650 | 709 | 15 % | 6.1 | 591 | 41 % | +16 pts |
| Lynx boréal | Europe | Peu commun | 5540 | 575 | 10 % | 5.9 | 430 | 42 % | +18 pts |
| Loup gris | Europe | Peu commun | 5971 | 575 | 10 % | 6.4 | 472 | 41 % | +17 pts |
| Loutre cendrée | Asie | Peu commun | 6313 | 430 | 7 % | 4.2 | 352 | 50 % | +26 pts |
| Phoque gris | Europe | Commun | 6112 | 402 | 7 % | 3.6 | 297 | 20 % | -5 pts |
| Loutre d'Europe | Europe | Peu commun | 6568 | 326 | 5 % | 4.8 | 254 | 46 % | +22 pts |
| Léopard des neiges | Asie | Peu commun | 7906 | 252 | 3 % | 6.1 | 201 | 44 % | +19 pts |
| Manchot du Cap | Afrique | Peu commun | 7932 | 195 | 2 % | 5.2 | 129 | 43 % | +19 pts |
| Alligator américain | Amérique | Peu commun | 8087 | 181 | 2 % | 5.8 | 125 | 48 % | +23 pts |
| Bison d'Europe | Europe | Rare | 8120 | 170 | 2 % | 6.0 | 143 | 56 % | +31 pts |
| Jaguar | Amérique | Peu commun | 8477 | 176 | 2 % | 5.8 | 141 | 42 % | +17 pts |
| Dauphin rose de l'Amazone | Amérique | Rare | 9051 | 140 | 2 % | 5.5 | 120 | 52 % | +27 pts |
| Pygargue à tête blanche | Amérique | Rare | 8617 | 133 | 2 % | 5.5 | 110 | 67 % | +43 pts |
| Lion | Afrique | Rare | 8961 | 135 | 2 % | 5.5 | 116 | 54 % | +30 pts |
| Panda géant | Asie | Rare | 8705 | 131 | 2 % | 5.4 | 110 | 62 % | +37 pts |
| Tigre du Bengale | Asie | Rare | 8789 | 118 | 1 % | 5.6 | 95 | 75 % | +50 pts |
| Hippopotame | Afrique | Rare | 8962 | 119 | 1 % | 5.3 | 101 | 48 % | +23 pts |
| Aigle royal | Europe | Rare | 8855 | 111 | 1 % | 6.3 | 88 | 42 % | +17 pts |

## Continents

Selon le nombre d'espèces de ce continent en fin de partie.

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Amerique (3 espèces et plus) | 46 | 74 % | 25 % | +49 pts | 132 | 93 |
| Asie (3 espèces et plus) | 39 | 56 % | 25 % | +32 pts | 120 | 94 |
| Afrique (3 espèces et plus) | 49 | 55 % | 25 % | +30 pts | 122 | 93 |
| Europe (3 espèces et plus) | 39 | 51 % | 25 % | +26 pts | 121 | 94 |
| Afrique (1 ou 2 espèces) | 4748 | 29 % | 22 % | +7 pts | 98 | 90 |
| Amerique (1 ou 2 espèces) | 4227 | 29 % | 23 % | +7 pts | 98 | 91 |
| Asie (1 ou 2 espèces) | 4447 | 29 % | 23 % | +6 pts | 99 | 90 |
| Europe (1 ou 2 espèces) | 4284 | 28 % | 23 % | +5 pts | 100 | 90 |

## Types d'animaux

Selon le nombre d'espèces de ce type en fin de partie.

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| predateur (3 espèces et plus) | 33 | 61 % | 25 % | +36 pts | 124 | 94 |
| aerien (3 espèces et plus) | 74 | 53 % | 25 % | +28 pts | 118 | 93 |
| herbivore (3 espèces et plus) | 91 | 45 % | 25 % | +20 pts | 117 | 93 |
| predateur (1 ou 2 espèces) | 3943 | 35 % | 20 % | +15 pts | 104 | 88 |
| aquatique (3 espèces et plus) | 5 | 40 % | 25 % | ≈ +15 pts | 124 | 94 |
| aquatique (1 ou 2 espèces) | 3092 | 30 % | 23 % | +7 pts | 100 | 91 |
| herbivore (1 ou 2 espèces) | 5242 | 27 % | 23 % | +4 pts | 97 | 91 |
| aerien (1 ou 2 espèces) | 5282 | 26 % | 24 % | ≈ +1 pts | 96 | 91 |

## Raretés

Selon les animaux installés en fin de partie.

| | Joueurs concernés | Victoires avec | Victoires sans | Écart | Réputation avec | Réputation sans |
|---|---|---|---|---|---|---|
| Rare installés (2 et plus) | 20 | 90 % | 25 % | +65 pts | 135 | 94 |
| Rare installé (1) | 843 | 55 % | 23 % | +33 pts | 118 | 92 |
| Peu commun installés (2 et plus) | 725 | 55 % | 23 % | +32 pts | 121 | 92 |
| Peu commun installé (1) | 3759 | 39 % | 18 % | +21 pts | 109 | 86 |
| Commun installés (2 et plus) | 3643 | 27 % | 24 % | +3 pts | 100 | 90 |
| Commun installé (1) | 6158 | 19 % | 31 % | -12 pts | 87 | 101 |

## D'où vient la réputation

- beaute : 11 %
- boutique : 5 %
- frequentation : 59 %
- labels : 1 %
- legendaires : 1 %
- objectifs : 7 %
- prestige : 10 %
- spectacles : 6 %
