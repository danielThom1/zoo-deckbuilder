# ZooLife : manuel du projet

*État au 14/11/2026, branche `interface-comite`.*

Ce document rassemble ce qu'il faut savoir pour jouer, maintenir et faire évoluer ZooLife : règles, Godot, organisation du code, IA, études, multijoueur, classement en ligne, ressources graphiques et sonores, et publication sur Steam. Pour le détail de chaque lot, voir `CLAUDE.md` (journal technique) et `GDD.md` (règles de conception).

---

## 1. Le jeu en bref

ZooLife est un jeu de gestion vu du dessus. Il mêle deux mécaniques :
- un **paquet de cartes de collaborateurs** : on pioche une main chaque matin, on paie le salaire de ceux qu'on mobilise, on recrute et on améliore ;
- la **construction d'un zoo** sur une carte générée.

On joue de 1 à 4, contre des IA ou entre humains. La carte est la même pour tous, et chacun construit sur sa propre copie. Le récit est celui d'une parodie d'entreprise. Hubert de la Marge, cadre de ZooLife™, commente la partie. La nuit est un conseil d'administration, et la fin un rapport aux actionnaires.

### Modes de jeu
| Mode | Principe |
|---|---|
| **Partie classique** (`course`) | Le premier à **120 de réputation** gagne. Fin forcée au jour 22. |
| **Réserve naturelle** (`nature`) | On ne modifie pas le terrain : pas de Terrassier ni de Paysagiste, pas d'aménagement. Un animal ne s'installe que là où son motif existe déjà. Les enclos sont plus grands (60 cases). |
| **Gestion libre** (`cozy`) | En solo, sans objectif ni fin, sans maladie. 90 d'argent au départ, des naissances, et un livre d'or. |
| **Défis** | 10 jours contre 3 IA fixes, avec un marché identique pour tous. Le score est la réputation du jour 10. 4 défis permanents, plus un défi de la semaine, avec un classement en ligne. |
| **Multijoueur** | De 2 à 4 humains, complétés par des IA. |
| **Tutoriel** | Une partie guidée par Hubert. |

### Déroulement d'une partie
1. **Draft** : 10 tours. À chaque tour, il y a une carte de plus que de joueurs, et chacun en prend une à tour de rôle. Les premiers tours donnent des cartes plus faibles. Les objectifs de la partie sont tirés avant le draft.
2. **Jour** : 5 minutes en temps réel, en pas de temps fixes (10 par seconde).
   - Au matin, on pioche 4 cartes. Mobiliser une carte coûte son salaire. Le bouton **+4** cède la journée d'une carte contre 4 d'argent.
   - On donne des ordres par clic droit : récolter du bois, de la pierre ou de l'or, construire, aménager le terrain, tenir un poste (guichet, cuisine, boutique…), faire du lobbying à la Mairie.
   - Un événement peut toucher tous les zoos pour la journée.
3. **Nuit** : un conseil en étapes, chacun jouant à son tour dans l'**ordre d'influence**.
   - Achats : **contrats d'animaux**, puis **collaborateurs**, puis **cartes d'action**.
   - **Bonus** : le premier en influence choisit un bonus du lendemain, appliqué à tous les zoos.
   - **Équipe** : montées de niveau, puis une amélioration ou un licenciement.
4. **Fin** : un rapport aux actionnaires, avec podium, courbes, sources de réputation et replays des IA.

### Règles essentielles (chiffres dans `game/data/*.json`)
- **Départ** : 30 d'argent, 15 bois, 15 pierre, un paquet de 8 cartes, une main de 4, et un camp en bas de la carte relié à l'Accès.
- **Ouvrir le zoo** demande quatre choses :
  - une **enceinte** fermée (murs, montagnes ou eau avec ponton) ;
  - une **entrée** ;
  - au moins un **animal** installé ;
  - un accès depuis la route.

  Aucun animal ne peut arriver tant que l'enceinte n'est pas fermée.
- **Animaux** (40 espèces sur 4 continents, de 4 types : herbivore, prédateur, aquatique, aérien ; 3 paliers : commun, peu commun, rare) :
  - on achète un contrat la nuit ;
  - l'animal demande un **motif de terrain** (prairie, forêt, eau, rocher, sable), comme dans *Harmonies*, et parfois un aménagement (grand arbre, bassin…) ;
  - on lui construit un enclos (clôtures, ou mur du parc) qui contient ce motif ;
  - les rares ont un effet particulier.
- **Réputation** : surtout les visiteurs, selon l'attractivité des animaux, avec les affinités de continent, et selon la propreté. S'y ajoutent :
  - les spectacles du Kiosque et la boutique ;
  - le prestige politique (+3 et +1 pour les deux premiers en influence) ;
  - les labels achetés en or ;
  - les collaborateurs légendaires (niveau 6) ;
  - les objectifs ;
  - la beauté (décorations de l'Intendance).
- **Capacité** : un visiteur pour 3 cases du parc.
- **Entretien** :
  - la nourriture est payée chaque matin, une fois le zoo ouvert ;
  - la propreté s'entretient (Agent d'entretien) ;
  - les maladies se soignent (Soigneur) ou guérissent seules en 2 nuits.
- **Influence** : du lobbying à la Mairie, efficace à 100 % pour le Lobbyiste et à 60 % pour les autres. Le Journaliste n'en fait pas, et un Journaliste rival en visite retire 1 d'influence par minute. À égalité, l'ordre est tiré au hasard.
- **Plan de relance** : un joueur en retard en réputation a une remise de 1 % par point de retard, 30 % au plus.
- **Contrats** : leur prix augmente de 4 % par jour, et le marché ne se renouvelle que lorsqu'un contrat est acheté.
- **Cartes d'action** : à usage unique, elles prennent une place dans la main. **Cadres** : certains collaborateurs ont une action « Jouer », une fois par jour.
- **Progression** : de l'expérience en jours de travail, un choix d'amélioration à chaque niveau, et le statut légendaire au niveau 6.

---

## 2. Le projet sur le disque

```
C:\Users\danie\Godot\
├─ game\                 projet Godot (ouvrir game\project.godot)
│  ├─ scripts\           code GDScript (voir §4)
│  │  └─ rendu\          rendu BD de la carte (sol, décors, sprites, vie)
│  ├─ data\              règles chiffrées en JSON (voir §5)
│  ├─ assets\bd\         sprites, décors, polices, logos, Hubert
│  ├─ assets\audio\      musiques, bruitages, cris d'animaux
│  ├─ assets\vitrine\    partie enregistrée du fond vivant du menu
│  ├─ ui\                composants, icônes, polices, galerie
│  └─ tests\             tests, mesures, études, outils de capture
├─ docs\                 maquettes (handoff_*), prompts d'images et de sons, SQL, rapports
├─ tools\                anciens générateurs Python (ne plus lancer, voir §10)
├─ GDD.md                document de conception
├─ CLAUDE.md             journal technique (à lire en premier)
├─ lancer_etude.bat      lance une étude des IA
└─ rapport_*.md          rapports d'équilibrage et d'étude
```

Fichiers locaux **à ne jamais commiter** :
- `game/export_presets.cfg` ;
- les `.bundle` ;
- les `.exe` ;
- `etude_reprise.json` ;
- `ia_niveaux_candidat.json`.

---

## 3. Godot

- **Version** : Godot **4.7.2** (pas d'autre version : le format des scènes et l'import en dépendent).
- **Exécutable** (Godot n'est pas dans le PATH) :
  - PC fixe : `C:\Users\danie\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe` ;
  - PC portable : `C:\Users\danie\zoodeck\…\Godot_v4.7.2-stable_win64_console.exe`.
- **Écran de référence** : 1600 × 900, en `stretch canvas_items` et aspect `expand`. L'interface s'adapte aux autres résolutions.
- **Lancer le jeu depuis l'éditeur** : F5. Certaines fonctions n'existent que dans l'éditeur :
  - regarder des IA (spectateur) ;
  - le bouton « DÉV. ▾ » du menu ;
  - le replay d'étude.

### Commandes utiles
Remplacez `godot` par le chemin de l'exécutable.
```
godot --headless --path game --import                                  # après tout ajout d'image, de son ou de class_name
godot --headless --path game --script res://tests/sim_test.gd          # test des règles (~40 s)
godot --headless --path game --script res://tests/replay_test.gd       # les replays restent fidèles
godot --headless --path game --script res://tests/modes_test.gd        # modes de partie
godot --headless --path game --script res://tests/defi_test.gd         # tirages identiques des défis
godot --path game --resolution 1600x900 -- --tutoriel --tuto-auto --tuto-dossier=C:/chemin   # tutoriel joué seul
godot --path game -- --seed=7 --autodraft --shot=C:/chemin/capture.png # capture d'écran
```
Les options de capture (`--menu=`, `--defis`, `--statistiques`, `--aide=`, `--conseil=`, `--marche`, `--endday --etape=…`, `--zoom=`…) sont listées dans `CLAUDE.md`.

### Pièges connus
- En `--headless`, une erreur de script **bloque** le processus au lieu de quitter. Lancez les tests avec un délai maximal (`timeout 240 godot …`).
- Après l'ajout d'une `class_name` ou d'une image, relancez `--import`.
- Typage : dans une lambda, `:=` ne déduit pas toujours le type, et un `match` n'y est pas permis.
- `TextureRect` : réglez `expand_mode` **avant** `texture`.
- Pour les règles, gardez `PackedFloat64Array` (`PackedFloat32Array` arrondit et casse les replays).
- Le « É » écrasé en capitales vient de la police Barlow Condensed. Ce n'est pas un bug.

### Export
L'export Windows utilise `game/export_presets.cfg`, un fichier **local, non commité**. Son filtre d'inclusion doit contenir `assets/vitrine/*.txt`, sinon le fond vivant du menu manque. On distribue le `.exe` avec son `.pck`, ou un `.exe` qui embarque le pck. Aucun installateur n'est nécessaire.

---

## 4. Organisation du code

### Le cœur (sans interface, partagé par le jeu, les tests et les études)
| Fichier | Rôle |
|---|---|
| `game_data.gd` | Charge les JSON de `data/`. |
| `map_generator.gd`, `game_map.gd` | Génèrent la carte à partir d'une graine, puis gèrent le terrain, les chemins (A*) et la praticabilité. |
| `match.gd` (`Match`) | La partie : draft, jours, nuit en étapes, marchés, bonus, objectifs, fin, journal pour les replays. |
| `game_state.gd` (`GameState`) | Le zoo d'un joueur : argent, stock, paquet, collaborateurs, chantiers, animaux, visiteurs, réputation, toutes les actions possibles (`deploy`, `place`, `order`, `install_animal`…). |
| `ai_controller.gd` (`AIController`) | L'IA d'un joueur (voir §6). |
| `modes.gd` (`ModesPartie`) | Ajuste une copie des données pour un mode. |
| `defis.gd` (`Defis`) | Défis fixes et défi de la semaine. |
| `commandes.gd` (`Commandes`) | Codage des ordres du joueur, liste blanche, empreinte d'état. |
| `replay.gd`, `sauvegarde.gd` | Replays et sauvegardes (voir §8). |

### L'interface
| Fichier | Rôle |
|---|---|
| `main.gd` | La scène de jeu : dessin de la carte, entrées souris et clavier, HUD de jour, sons du monde, Hubert, conseils, vitrine du menu. **Tout ordre du joueur passe par `_cmd`.** |
| `menu_principal.gd` | Menu (sommaire, fiches de mode, note du défi, fond vivant). |
| `draft_comite.gd`, `conseil.gd`, `marche_soir.gd`, `fin_comite.gd` | Draft, nuit, marché consultable de jour, rapport de fin. |
| `aide.gd`, `tutoriel.gd`, `conseils.gd`, `bulle_hubert.gd` | Glossaire, tutoriel, conseils d'Hubert, bulles. |
| `fenetre_defis.gd`, `classement.gd`, `statistiques.gd`, `fenetre_pseudo.gd` | Défis, classement en ligne, statistiques et succès. |
| `reglages.gd`, `sons.gd` | Réglages (`user://reglages.cfg`), musique et effets. |
| `reseau.gd`, `salon.gd` | Multijoueur (voir §9). |
| `ui_tokens.gd`, `ui/composants/composants.gd` | Couleurs, polices, thème, composants communs. |
| `rendu/*` | Carte en style BD : `CarteBD` (sol en shader), `RoutesBD`, `DecorBD`, `SpritesBD`, `VieBD`, et l'essai isométrique `Vue25D` (F2). |

### Règle d'or du déterminisme
Une partie se rejoue à l'identique à partir de sa graine et de son journal d'ordres. C'est la base des replays, du multijoueur et de la vérification des scores. Donc :
- une règle n'utilise jamais le temps réel ni un hasard autre que les flux de la partie (`rng`, flux du marché, flux du jour) ;
- l'interface ne modifie jamais l'état de la partie autrement que par `_cmd` ;
- tout ce qui fait avancer une partie solo est noté dans le journal (`Match.noter`).

Après une modification de règle, `replay_test` doit passer, et les anciens replays d'étude cessent d'être fidèles. C'est normal.

---

## 5. Données (`game/data/`)

| Fichier | Contenu |
|---|---|
| `buildings.json` | Terrains, extraction, aménagements, bâtiments, marché, zoo (maladie, naissances, enclos), sources de réputation, objectifs, presse, **partie** (argent de départ, objectif 120, jour max 22). |
| `workers.json` | Règles des collaborateurs (main, paquet, expérience, lobbying), métiers (24), traits, améliorations, évolutions, cartes d'action. |
| `animals.json` | 40 espèces : motif, palier, continent, type, prix, attractivité, effets des rares. |
| `events.json` | Événements du matin. |
| `hubert.json` | Répliques d'Hubert par moment, expressions, slogans, rivaux. |
| `personnages.json` | Les 40 personnages (prénom, genre, feuille de sprites). |
| `ia_niveaux.json` | Stratégies des niveaux d'IA, écrites par l'étude. |
| `ia_evolution.json` | Dernière génération d'une étude. |
| `ia_difficile.json` | Ancien repli. |
| `defis.json` | Les défis fixes et leurs IA figées. |
| `classement.json` | Adresse Supabase et **clé publique** uniquement. |

Équilibrer, c'est d'abord modifier ces fichiers. Ensuite, on relance `sim_test`, puis une mesure (`mesure_niveaux`, `balance_sim`), voire une étude.

---

## 6. L'IA

### Comment elle joue
Chaque IA est un `AIController` attaché à un `GameState`. Elle réfléchit toutes les 2 secondes de jeu, et reçoit des appels au matin (`on_day_start`) et aux étapes de la nuit (`on_night_stage`, `on_night_bonus`, `on_night_team`).

- **Choix du parc** dès le jour 1 (`_zoo_score`) : la taille vient de la stratégie, le score tient compte des motifs du marché. En Réserve naturelle, il ne compte que les motifs exacts.
- **Plan de chantier** : murs de l'enceinte de proche en proche, entrée, route des visiteurs, premier enclos.
- **Répartition** (`_repartir`, toutes les 30 s) : les collaborateurs sont partagés entre bâtisseurs et récolteurs pour finir au plus tôt.
- **Postes** une fois le zoo ouvert (guichet, cuisine, entretien, soins), en gardant des bras pour les chantiers (`_builders_needed`, `_release_posts`).
- **Contrats** (`_contract_score`) : la réputation attendue d'ici la fin, moins le travail nécessaire selon l'équipe. Un contrat s'achète s'il a une place dans le parc ou après un agrandissement (`_can_extend_for`), avec une épargne possible pour un meilleur contrat.
- **Embauches** : selon les besoins du plan (`_besoin_bonus`).
- **Cartes d'action** : achetées si leur gain dépasse leur prix, en comptant la journée d'un collaborateur qu'elles remplacent en main (`_cout_place_en_main`).
- **Fin de partie** (`_fin_de_partie`) : les dépenses sont comparées en rendement (Kiosque, Snack, Intendance, Bureau des acquisitions, campagnes) au meilleur contrat du marché.
- **Agence d'intérim** : pour faire venir un aménageur, seulement si c'est rentable (`_agence_rentable`).

### Les stratégies
Une stratégie est un dictionnaire de réglages : taille du parc, `rush_or`, `camp`, `lobbying`, `spectacle`, `eclair`, `agrandir`, cibles de continent ou de type, `explore`… Elle contient aussi des préférences apprises : poids des métiers, traits, animaux, cartes et améliorations. La valeur par défaut est `DEFAULT_STRATEGY` dans `ai_controller.gd`.

### Les niveaux
`Main.strategies_du_niveau` lit `ia_niveaux.json` et décale les niveaux :
- **Facile** = l'ancien Moyen ;
- **Moyen** = l'ancien Difficile ;
- **Difficile** = l'ancien Difficile avec 50 d'argent au départ (`argent_depart`).

Le joueur humain part toujours à 30. Les Défis gardent leurs IA figées (`defis.json`).

### Outils de diagnostic (`game/tests/`)
| Outil | Usage |
|---|---|
| `mesure_niveaux.gd -- --niveau=difficile --graines=1-30 [--argent=N] [--adverses=f.json]` | Jour moyen de victoire, ou duel contre d'autres stratégies. |
| `mesure_ia.gd -- --graines=… [--mixte=reglage] [--niveaux2=f.json]` | Marche par tâche, chantiers quittés, ouverture, duels de réglages. |
| `trace_ia.gd -- --gi=N --joueur=J` | Une IA jour par jour. |
| `nature_trace.gd -- --graine=3 --joueur=0 [--mode=course] [--marche]` | Chaque soir : parc, contrats, chantiers, stock, tâches à midi, et place de chaque contrat du marché. |
| `nature_ia.gd -- --graines=… --modes=…` | Bilan de la Réserve naturelle. |
| `trace_equipe.gd -- --graines=1-6` | Pourquoi une IA mobilise peu de collaborateurs. |
| `balance_sim.gd -- --parties=32` | Comparaison des 29 stratégies écrites. |

### Faiblesses connues
- La **marche** pèse lourd : environ 38 % du temps des collaborateurs. Réduire ce temps perdu est la piste la plus prometteuse pour gagner un ou deux jours.
- Des contrats attendent un Paysagiste ou un Terrassier qui n'est pas pioché.
- **Réserve naturelle** : l'IA installe moins d'animaux (1,5 contre 2,5 à 3,3 en partie classique), et ses contrats achetés attendent leur enclos.
- Les objectifs « 120 visiteurs », « collaborateurs au niveau 5 », « cadres » et « effectif » sont ignorés.

### Piste de travail : comparer l'IA à un joueur humain (Réserve naturelle)
Un bon joueur sait déjà où sont les motifs et choisit son enceinte en conséquence. Pour voir ce qui manque à l'IA :
1. Jouer quelques parties en Réserve naturelle **à graine connue** (`--seed=N --mode=nature`), en solo contre des IA. Le journal de la partie est gardé : c'est le replay de l'écran de fin.
2. Écrire un outil qui rejoue la partie humaine et sort, jour par jour, les mêmes relevés que `nature_trace.gd` :
   - jour d'ouverture ;
   - forme et taille de l'enceinte ;
   - contrats achetés et nuit d'arrivée de chaque animal ;
   - temps passé par tâche ;
   - embauches.
3. Lancer `nature_trace.gd` sur la même graine pour les IA, puis comparer les écarts : choix du parc, ordre des achats, enclos posés près des motifs, part de la marche.

Les écarts montreront les décisions à changer dans `_zoo_score`, `_pattern_fit_maps` et `_night_contracts`.

---

## 7. Les études (entraînement des IA)

Une étude fait évoluer des « génomes » (stratégies et préférences) en les faisant s'affronter. Environ 90 % des parties servent à l'évolution, et 10 % à une finale entre stratégies écrites et apprises.

- **Lancement** : `lancer_etude.bat` à la racine. Il demande :
  - le nombre de parties ;
  - l'heure de fin ;
  - la reprise éventuelle ;
  - l'argent de départ (50 par défaut) ;
  - la mise à jour des niveaux (`auto`, `oui` ou `non`).

  Le script utilise tous les cœurs sauf 2, pour environ 500 parties par heure.
- **Ce qu'elle écrit** :
  - `rapport_etude.md` (forts et faibles, métiers, traits, cartes, animaux, sources de réputation, rattrapage) ;
  - `game/data/ia_evolution.json` à chaque génération ;
  - `etude_reprise.json` (pour reprendre, non commité) ;
  - après la finale, `ia_niveaux.json`. En mode `auto`, ce fichier n'est remplacé que si la finale a au moins 80 % des parties de la précédente ; sinon le résultat va dans `ia_niveaux_candidat.json` ;
  - les replays `replay_plus_courte.json` et `replay_ia_a_zero_N.json`.
- **Règles de prudence** :
  - **Ne modifiez aucun fichier du jeu pendant une étude** : ses processus relisent scripts et données à chaque génération.
  - **Ne lancez jamais `evolution.gd -- --total=0`** pour vérifier que le code compile : cela efface les `replay_ia_a_zero_*.json`.
  - Un message « Parse JSON failed » isolé est sans conséquence.
- **Après une étude** : comparez les nouveaux niveaux aux anciens avec `mesure_niveaux --adverses=…` avant de les garder.

---

## 8. Replays, sauvegardes, statistiques

- **Replay** : la partie est rejouée, rien n'est filmé (graine, paramètres, journal d'ordres). « Revoir sa partie » existe sous chaque IA à la fin d'une partie solo, sauf après une reprise de sauvegarde. Un replay n'est fidèle qu'à la version des règles qui l'a produit.
- **Sauvegarde** : `user://sauvegarde.txt`, enregistrée chaque matin et au retour au menu. Au chargement, la journée est rattrapée au point exact, empreinte vérifiée. Il n'y a pas de sauvegarde en multijoueur. Si `Sauvegarde.VERSION` change, il faut réenregistrer la partie du fond de menu (`tests/vitrine_fond.gd`).
- **Fichiers du joueur** (`%APPDATA%\Godot\app_userdata\…`) : `reglages.cfg` (réglages et conseils vus), `statistiques.json` (pseudo, parties, collection, succès), `cartes/` (vignettes). Ne les supprimez jamais sans l'accord du joueur.

---

## 9. Multijoueur

- **Principe** : chaque machine fait tourner la même partie, avec la même graine et des pas fixes, et **seuls les ordres circulent**.
  - L'hôte envoie 10 trames par seconde.
  - Chaque matin, 20 s de préparation, sans pause ; la vitesse est celle du plus lent.
  - Les empreintes d'état sont comparées toutes les 5 s. Une désynchronisation affiche une alerte, sans resynchronisation.
- **Connexion actuelle** : ENet en UDP, port 7777 par défaut, réglable par l'hôte (`Reseau.lire_adresse` lit `adresse:port` et `[ipv6]:port`). L'hôte tente d'ouvrir le port par UPnP (`Reseau.ouvrir_box`, dans un fil à part ; la redirection est retirée à la fermeture). Sinon : redirection à la main, IPv6, ou un réseau privé (Tailscale, ZeroTier).
- **Ajouter un ordre** : l'ajouter à la liste blanche `Commandes.ORDRES` et le faire passer par `_cmd`.
- **Abandon** : un joueur qui part est remplacé par une IA (`Match.remplacer_par_ia`).
- **Test local** : `godot --headless --path game -- --mp-hote --mp-jours=3`, et dans une autre fenêtre `-- --mp-rejoindre=127.0.0.1 --mp-jours=3`.
- **Pour Steam** : passer par le réseau de Steam (invitation d'un ami, relais), ce qui supprime IP et VPN. Seule la couche de transport change, le reste est déjà déterministe.

### Organiser une partie depuis votre ordinateur, pas à pas

**Ce qu'il faut savoir avant**
- Vous **hébergez** : votre ordinateur sert de point de rencontre, et vos amis s'y connectent.
- Tout le monde doit avoir **exactement le même jeu** : envoyez-leur le même `.exe` (et son `.pck` s'il est à part). Le salon refuse un joueur dont les fichiers de règles (`animals.json`, `workers.json`, `buildings.json`, `events.json`, `personnages.json`) diffèrent. Il ne compare pas le code : un `.exe` d'une autre version, avec les mêmes règles, serait accepté puis se désynchroniserait en cours de partie.
- L'hôte choisit le mode dans le salon : **partie classique** ou **Réserve naturelle**. Pas de sauvegarde : si l'hôte quitte, la partie s'arrête.
- **Port utilisé** : 7777 en UDP par défaut. L'hôte peut le changer dans le salon (champ « Port UDP »), et les autres joueurs tapent alors `adresse:port` (ex. `82.65.10.21:27777`, ou `[2a01:…]:7777` en IPv6).

**Étape 1 : choisir comment vos amis vous joignent**

| Situation | Adresse à donner | Préparation |
|---|---|---|
| **Même maison** (même box, Wi-Fi ou câble) | L'adresse locale de votre PC, affichée par le salon (ex. `192.168.1.23`) | Aucune, à part le pare-feu (étape 2). |
| **Par Internet, avec Tailscale** (conseillé) | Votre adresse Tailscale (`100.x.y.z`) | Tout le monde installe Tailscale. |
| **Par Internet, ouverture automatique** | L'adresse affichée par le salon après « Port ouvert sur la box » | Aucune, si l'UPnP est activé sur la box (c'est souvent le cas par défaut). |
| **Par Internet, avec ouverture du port à la main** | Votre adresse IP publique (avec `:port` si ce n'est pas 7777) | Rediriger le port UDP sur votre box. |
| **Par Internet, en IPv6** | L'adresse IPv6 affichée par le salon | Vos amis doivent avoir l'IPv6, et le pare-feu IPv6 de votre box doit laisser passer le port. |

*Tailscale* (gratuit, tailscale.com) crée un réseau privé entre vos ordinateurs, sans toucher à la box :
1. Vous créez un compte Tailscale (avec un compte Google ou Microsoft) et l'installez sur votre PC.
2. Dans la console d'administration Tailscale, menu *Users*, *Invite users*, vous invitez vos amis. Ils installent Tailscale et se connectent avec le lien reçu.
3. L'icône Tailscale, près de l'horloge, affiche votre adresse en `100.…` : c'est celle à donner.

*Ouverture automatique* : quand vous hébergez, le jeu demande à la box d'ouvrir le port (UPnP) et affiche l'adresse publique à donner. S'il écrit « Ouverture automatique impossible », passez à l'ouverture à la main ou à Tailscale.

*Ouverture du port à la main* :
1. Notez l'adresse locale de votre PC (affichée par le salon à l'étape 3, ou `ipconfig` dans un terminal, ligne « Adresse IPv4 »).
2. Ouvrez l'interface de votre box (Freebox : mafreebox.freebox.fr ; Livebox : 192.168.1.1 ; Bbox : mabbox.bytel.fr ; SFR : 192.168.1.1), rubrique « Redirection de ports » ou « NAT/PAT ».
3. Créez une règle : protocole **UDP**, port externe **7777**, port interne **7777**, vers l'adresse locale de votre PC.
4. Votre adresse IP publique s'affiche dans l'interface de la box (ou sur un site comme « quel est mon IP »).
5. Pour que l'adresse locale ne change pas, réservez-la à votre PC dans la box (« bail DHCP statique »).

*Box à IPv4 partagée* (Bbox et d'autres) : la box n'accepte qu'une plage de ports, par exemple « Les ports doivent être compris entre 24577 et 32767 ». Votre adresse IPv4 publique est partagée avec d'autres abonnés et vous n'avez droit qu'à ces ports. Deux façons de faire :
- dans le salon, mettez un port de la plage (ex. 27777) dans « Port UDP », et redirigez ce même port (externe et interne) vers votre PC ;
- ou gardez 7777 dans le salon et redirigez le port externe 27777 vers le port interne 7777.

Dans les deux cas, vos amis tapent `votre_adresse:27777`. Autre possibilité : demander une IPv4 complète à l'opérateur.

**Étape 2 : le pare-feu de Windows**

La première fois que vous cliquez sur « Héberger une partie », Windows demande s'il faut autoriser le jeu. Cochez **Réseaux privés** (et **Réseaux publics** si vous jouez par Internet), puis « Autoriser ». Si la fenêtre n'est pas apparue ou si vous avez refusé : *Paramètres Windows › Confidentialité et sécurité › Sécurité Windows › Pare-feu et protection du réseau › Autoriser une application via le pare-feu*, puis cochez ZooLife (ou Godot) dans les deux colonnes.

**Étape 3 : ouvrir le salon (vous, l'hôte)**
1. Lancez le jeu, puis au menu choisissez **Multijoueur**, et **Ouvrir le salon**.
2. Tapez votre nom (16 caractères au plus), et changez le port si besoin.
3. Cliquez sur **Héberger une partie**. Le salon affiche « En attente de joueurs », vos adresses locales (et Tailscale), votre adresse IPv6, puis le résultat de l'ouverture automatique du port.
4. Donnez à vos amis l'adresse choisie à l'étape 1.

**Étape 4 : rejoindre (vos amis)**
1. Ils lancent le jeu, puis **Multijoueur** et **Ouvrir le salon**.
2. Ils tapent leur nom, puis l'adresse de l'hôte dans « Ou rejoindre », et cliquent sur **Rejoindre**.
3. Leur nom apparaît dans la liste des joueurs, chez tout le monde, et chez eux le salon affiche « Connecté. L'hôte lancera la partie ».

**Étape 5 : lancer (vous)**
1. Choisissez de compléter jusqu'à 4 joueurs avec des IA, ou de jouer entre humains seulement.
2. Cochez « IA difficiles » si vous voulez le niveau Difficile, et « Réserve naturelle » pour ce mode.
3. Cliquez sur **Lancer la partie** (il faut au moins 2 humains). La carte est tirée au hasard et la même pour tous.

**Pendant la partie**
- Chaque matin, 20 s de préparation. Pas de pause, et la vitesse suit le joueur le plus lent.
- La journée se termine quand tout le monde a cliqué « Terminer la journée ».
- Les choix de la nuit ont un temps limite : 30 s au draft et au bonus, 45 s par tour de marché, 60 s pour l'équipe.
- Un joueur qui quitte est remplacé par une IA.
- Une alerte « désynchronisation » signale que les parties ne sont plus identiques : il faut relancer.

**Si ça ne marche pas**

| Message | Cause probable |
|---|---|
| « Connexion impossible » | Mauvaise adresse, port non redirigé, ou pare-feu de l'hôte. Essayez d'abord à deux dans la même maison, puis avec Tailscale. |
| « Impossible d'ouvrir le port … » | Une autre partie est déjà ouverte sur ce PC : fermez-la, ou changez de port. |
| « Adresse invalide » en tapant `adresse:port` | Le joueur a un jeu d'avant le 15/11, qui ne connaît pas le port : envoyez-lui le nouveau `.exe`. |
| « Toujours aucune réponse » | Adresse ou port faux, salon de l'hôte fermé, ou versions différentes : comparez le code « Version du jeu » en bas du salon. |
| « Versions du jeu différentes » | Les fichiers de règles diffèrent : renvoyez le même `.exe` à tout le monde. |
| « La partie a déjà commencé » ou « La partie est complète » | Le salon est fermé aux nouveaux joueurs (4 au plus). |

Certaines box et certains opérateurs (connexion 4G/5G, fibre en « IP partagée ») empêchent toute redirection de port : Tailscale est alors la seule solution.

**Essayer seul sur un PC** : lancez le jeu deux fois. Dans la première fenêtre, hébergez. Dans la seconde, rejoignez l'adresse `127.0.0.1`.

---

## 10. Classement en ligne (Supabase)

- **Base** : `docs/supabase_classement.sql` crée la table `scores` (sans lecture directe) et les fonctions `soumettre_score`, `classement`, `replay_semaine_precedente` et `vainqueur_semaine_precedente`. Après chaque modification, relancez le script dans l'éditeur SQL de Supabase.
- **Visibilité** : le top 10 est visible par tous, avec les pseudos. Un joueur hors du top 10 ne voit que sa propre ligne, jamais celle des autres.
- **Connexion** : anonyme. `game/data/classement.json` contient l'adresse et la **clé publique**, jamais la clé secrète.
- **Vérifier un score suspect** : copiez la colonne `replay` dans un fichier, puis lancez `tests/verifier_score.gd -- --fichier=…`, et cochez `verifie` ou `exclu`.
- **Semaine** : elle se termine le lundi à 0 h en temps universel.

---

## 11. Graphismes, sons, textes

- **Style** : « BD néo ligne claire », avec une interface « Le Comité ». Les maquettes de Claude Design sont dans `docs/handoff_bd`, `docs/handoff_comite` et `docs/handoff_menus`.
- **Images** : elles sont générées par IA à partir des prompts de `docs/prompt_*.md`, puis découpées par les scripts de `docs/handoff_bd/generateurs/` :

  | Script | Contenu |
  |---|---|
  | `personnages_planches.py` | 40 personnages, 8 gestes, marche de biais |
  | `animaux_planches.py` | animaux |
  | `batiments_planches.py` | bâtiments |
  | `clotures_planches.py` | clôtures |
  | `hubert_logos.py` | Hubert et logos |

  Après un découpage, relancez `--import`.
- **Scripts à ne plus lancer** : `tools/personnages.py` (il écraserait `personnages.json`), `tools/audio.py` (il écraserait les sons), `hubert_logos.py` pour le logo (il réintroduirait la faute de « mérite »).
- **Sons** (`assets/audio/`) : musiques, bruitages et 40 cris `cri_<espèce>`, avec repli sur `cri_<type>`. Ils sont générés par IA et préparés par des scripts (mono, silences coupés, volume égalisé). `Sons.effet`, `Sons.musique` et `Sons.ambiance` acceptent .ogg, .mp3 et .wav, ainsi que les variantes `nom_2`.
- **Polices** : Barlow, Barlow Condensed, IBM Plex Mono, Bangers, toutes sous licence OFL.
- **Textes** : tout est en français, écrit en dur dans le code et dans `hubert.json`. Le vocabulaire visible parle de « collaborateurs » et de « mobiliser » ; les identifiants du code restent `ouvriers`, `deploy`.
- **Version anglaise** (depuis le 18/11/2026) : le jeu reste écrit en français ; la langue se choisit dans les Réglages (par défaut celle du système). `scripts/traduction.gd` reconnaît chaque texte français au moment de l'afficher et le remplace par sa version anglaise, prise dans `game/lang/en.json` (clé = texte français, valeur = anglais). Les textes qui contiennent des nombres ou des noms (« Salaire 4 », « Pris par PanZoo ») sont reconnus par gabarit ; ce qui n'est pas dans la table reste en français.
  - **Ajouter ou modifier un texte** : après avoir écrit de nouveaux textes en français, lancez `python tools/traduction_extraire.py`. Il écrit `game/lang/a_traduire.json` (les textes sans traduction, valeurs vides) ; remplissez les valeurs, puis `python tools/traduction_extraire.py --fusion` les verse dans `en.json`. Les identifiants internes (couleurs, noms de fichiers) peuvent rester vides.
  - **Variables** : l'anglais doit garder les mêmes `%d`, `%s`, `{nom}` dans le même ordre (les `{…}` peuvent changer de place). `%0s` saute une valeur (un pluriel français « s » ou « x » inutile en anglais).
  - **Textes dessinés** (horloge, étiquettes de la carte, pancarte) : ils passent par `Traduction.t(texte)`, pas par la traduction automatique de Godot.
  - **Relecture d'Hubert** : `docs/hubert_anglais.md` (français et anglais côte à côte). L'image du logo garde son slogan français.
  - Contrôle : `godot --headless --path game --script res://tests/traduction_test.gd`, et captures avec `--langue=en`.

### Ajouter du contenu (liste de contrôle)
- **Une espèce** :
  - la décrire dans `animals.json` ;
  - préparer la planche de sprites (`animaux_planches.py`) ;
  - l'ajouter à la table `ANIMAUX` de `SpritesBD` ;
  - ajouter un cri `cri_<id>` ;
  - le glossaire se met à jour seul.
- **Un métier** :
  - le décrire dans `workers.json` (avec `nom_f`) ;
  - l'ajouter aux tables `METIERS` de `SpritesBD` ;
  - ajouter son texte dans `Aide.POSTES` s'il tient un poste ;
  - le prendre en compte dans l'IA (`poids_metiers`, postes) ;
  - les génomes repris sont complétés seuls.
- **Un bâtiment** :
  - le décrire dans `buildings.json` ;
  - préparer le sprite (et ses vues de biais si besoin) ;
  - l'ajouter à la table `BATIMENTS` ;
  - l'ajouter à l'IA si elle doit le construire.
- **Un ordre du joueur** : l'ajouter à `Commandes.ORDRES`, le faire passer par `_cmd`, et éventuellement lui associer un son dans `SONS_ORDRES`.
- **Une réplique d'Hubert** : l'ajouter dans `hubert.json > repliques.<moment>`, puis l'appeler par `GameState.annonce(moment, args, repli)`.

---

## 12. Maintenance : règles de travail

1. **Après toute modification** de `game_state.gd`, `match.gd` ou `ai_controller.gd` :
   - lancez `sim_test` et `replay_test` ;
   - relancez le tutoriel automatique si la partie guidée est concernée.
2. **Captures** : vérifiez l'écran modifié par une capture (`--shot`) à 1600 × 900, et à une autre résolution s'il s'agit de l'interface.
3. **Commits** : un commit par lot, poussé sur `origin`. Ne commitez jamais `export_presets.cfg`, les `.bundle`, les `.exe` ni `etude_reprise.json`.
4. **Pendant une étude** : ne touchez à rien dans `game/`.
5. **Secrets** : seule la clé publique de Supabase va dans le jeu.
6. **Journal** : notez chaque lot dans `CLAUDE.md` (ce qui change, les noms de fonctions, les mesures).
7. **Équilibrage** : il est volontairement repoussé à la fin des fonctionnalités. Il se fait par des mesures chiffrées (`mesure_niveaux`, `balance_sim`, études), jamais à l'intuition seule.

---

## 13. Publication sur Steam

### Intégration Steam : où on en est

**Étape 1 faite (30/11/2026) : démarrage et succès.**
- **Extension** : GodotSteam 4.24, version GDExtension, licence MIT, téléchargée depuis codeberg.org/godotsteam/godotsteam (seule la version Windows 64 bits est gardée), dans `game/addons/godotsteam/`. Elle apporte la bibliothèque de Valve `steam_api64.dll`, copiée seule à côté du `.exe` à l'export.
- **Module** : `game/scripts/steam_zoo.gd` (`SteamZoo`). Au démarrage, si Steam est lancé et la couche activée, le jeu se connecte. Sinon, rien ne change : le jeu reste jouable hors Steam.
- **Activation** : `game/data/steam.json`. `app_id` vaut 480 (Spacewar, le jeu de test de Valve) en attendant le vrai numéro, et `actif` vaut `false`. Tant que c'est le cas, un joueur qui a Steam ouvert n'apparaît pas « en train de jouer à Spacewar ». Pour les essais : `godot --path game -- --steam` ; `--sans-steam` coupe tout.
- **Succès** : chacun des 12 succès devient un succès Steam nommé `ZL_<ID>`. Ils sont débloqués en même temps que dans les Statistiques, et ceux déjà obtenus hors Steam sont recopiés au démarrage.

**À faire le jour où le jeu a son numéro Steam** :
1. Dans `data/steam.json`, remplacer 480 par le numéro et mettre `actif` à `true`.
2. Dans Steamworks, onglet Stats & Achievements, déclarer les 38 succès avec ces noms d'API, un titre et une description en français et en anglais, et deux icônes 256 × 256 (obtenu et grisé) :

| Nom d'API | Succès | Condition |
|---|---|---|
| `ZL_PREMIERE` | Première concession | Gagner une partie |
| `ZL_RESERVE` | Garde forestier | Gagner en Réserve naturelle |
| `ZL_RAPIDE` | Promotion éclair | Gagner avant le jour 10 |
| `ZL_OUVERTURE` | Portes ouvertes | Ouvrir son zoo au jour 3 ou avant |
| `ZL_SANS_AMENAGEUR` | Le terrain tel qu'il est | Gagner sans Terrassier ni Paysagiste |
| `ZL_CONTINENT` | Spécialiste | 4 espèces du même continent |
| `ZL_MONDE` | Tour du monde | Des espèces de 4 continents |
| `ZL_FAMILLE` | Heureux événement | 2 petits chez un même animal |
| `ZL_DEFI_100` | Actionnaire satisfait | 100 de réputation dans un défi |
| `ZL_COLLECTION_10` | Collectionneur | 10 espèces différentes |
| `ZL_COLLECTION_TOUTES` | Arche de ZooLife | Toutes les espèces |
| `ZL_LEGENDE` | Légende vivante | Un collaborateur au niveau 6 |
| `ZL_CONSEIL` | Conseil d'administration | Gagner 5 parties |
| `ZL_PDG` | Président-directeur général | Gagner 20 parties |
| `ZL_DIFFICILE` | Direction générale | Gagner contre des IA en Difficile |
| `ZL_FUSION` | Fusion-acquisition | Gagner en multijoueur contre un humain |
| `ZL_OPA` | OPA hostile | Gagner avec 40 points d'avance |
| `ZL_RELANCE` | Plan de relance | Gagner après avoir été dernier au jour 6 |
| `ZL_MENAGERIE` | Ménagerie | 8 animaux dans un zoo |
| `ZL_RARES` | Le rare, ça se paie | 3 animaux rares dans un zoo |
| `ZL_MONOCULTURE` | Monoculture | 6 espèces du même continent |
| `ZL_FOULE` | Bain de foule | 200 visiteurs en une journée |
| `ZL_JARDIN` | Jardin à la française | 12 décorations |
| `ZL_CERTIFIE` | Certifié conforme | Les 3 labels |
| `ZL_ATTRACTIONS` | Parc d'attractions | Boutique, Snack et Kiosque tenus le même jour |
| `ZL_TERRIEN` | Propriétaire terrien | Une enceinte de 600 cases |
| `ZL_EXPANSION` | Expansion éclair | Camp niveau 3 avant le jour 6 |
| `ZL_PANTHEON` | Panthéon | 2 collaborateurs légendaires |
| `ZL_RH` | Ressources inhumaines | 5 licenciements dans une partie |
| `ZL_EFFECTIF` | Effectif pléthorique | 14 collaborateurs |
| `ZL_PERSONNEL` | Tout le personnel | Les 40 personnages recrutés |
| `ZL_MAIRE` | Ami du maire | Premier en influence 5 nuits |
| `ZL_PRESSE` | Presse à scandale | Un rival licencié par votre Journaliste |
| `ZL_BONNE_AFFAIRE` | Bonne affaire | 3 contrats au Bureau des acquisitions |
| `ZL_PEPINIERE` | Pépinière | 6 naissances en Gestion libre |
| `ZL_HABITUE` | Habitué du comité | Le défi de la semaine 4 semaines |
| `ZL_TOP10` | Top 10 | Top 10 d'un défi en ligne |
| `ZL_ESSAI` | Période d'essai validée | Finir le tutoriel |

3. Publier les succès dans Steamworks (bouton « Publish »).

**Étape 2 faite (30/11/2026) : multijoueur par Steam.**
- **Dans le salon** (Steam actif) : « Créer un salon Steam » ouvre un salon réservé aux amis, puis la fenêtre d'invitation de Steam.
- **Pour l'ami** : il rejoint en acceptant l'invitation dans Steam, ou par « Rejoindre la partie » sur votre nom dans sa liste d'amis. Le jeu ouvre le salon et rejoint seul. Si le jeu était fermé, Steam le lance avec le salon en paramètre (`+connect_lobby`).
- **Réseau** : la connexion passe par le relais de Steam. Il n'y a ni adresse, ni port, ni box, ni VPN à régler. La partie se déroule exactement comme par adresse IP, et ce mode-là reste proposé en dessous.
- **Code** : `Reseau.heberger_steam`, `rejoindre_steam`, `inviter_amis` (`SteamMultiplayerPeer`) ; `SteamZoo.lobby_en_attente` et `main._invitation_steam`. Test : `godot --headless --path game --script res://tests/steam_salon.gd -- --steam` (Steam lancé).
- **Essai à deux avant d'avoir le numéro Steam** :
  1. Mettez `"actif": true` dans `data/steam.json` (numéro 480), exportez, et donnez ce `.exe` à votre ami.
  2. Lancez le jeu tous les deux, Steam ouvert ; vous devez être amis sur Steam. Vous apparaîtrez « en train de jouer à Spacewar », c'est normal.
  3. Créez le salon Steam et invitez votre ami. Il accepte l'invitation dans Steam pendant que son jeu est ouvert.
  4. Avec le numéro 480, une invitation acceptée alors que le jeu est fermé lancerait Spacewar, pas ZooLife : cela ne marchera qu'avec le vrai numéro.
  5. Remettez `"actif": false` avant d'envoyer une version à d'autres testeurs.

**Étapes suivantes** : sauvegarde dans le nuage (Auto-Cloud, réglée dans Steamworks : `sauvegarde.txt`, `statistiques.json`, `reglages.cfg`), puis mise en ligne des versions (SteamPipe).

### Avant la sortie
**Indispensable**
- **Une version anglaise.** Le chantier est important : il faut sortir les textes du code (`tr()` et fichiers de traduction de Godot), puis traduire en gardant l'humour d'Hubert. L'allemand, l'espagnol et le chinois peuvent suivre.
- **L'intégration Steam** (extension GodotSteam) :
  - les 12 succès en succès Steam ;
  - la sauvegarde dans le nuage (`user://`) ;
  - éventuellement le classement des défis par Steam ;
  - le multijoueur par invitation et relais Steam.
- **L'équilibrage complet**, et une IA plus homogène, surtout en Réserve naturelle.
- **La solidité** :
  - un rapport de plantage ;
  - des sauvegardes compatibles d'une version à l'autre ;
  - un essai sur un PC modeste (la carte coûte environ 13 ms à dessiner).

**Formalités**
- **Compte Steamworks** : 100 $ de frais par jeu, plus les formulaires fiscaux et bancaires.
- **Déclaration du contenu généré par IA** : images, sons, musiques. Le code n'est pas concerné.
- **Licences** : vérifiez que les générations Suno et ElevenLabs ont été faites avec un abonnement qui autorise l'usage commercial. Les polices, sous licence OFL, ne posent pas de problème.
- **Nom « ZooLife »** : vérifiez qu'il n'est pas déjà pris comme marque ou comme nom de jeu.

**Se faire connaître (le plus tôt possible)**
- **Une page « À paraître »** pour accumuler des listes de souhaits. Elle demande :
  - une image de couverture, faite par un humain de préférence ;
  - 5 à 10 captures ;
  - une bande-annonce de 60 à 90 s.
- **Une démo** (tutoriel et quelques jours), présentée au Steam Next Fest.
- **La bêta** par Steam Playtest, qui remplace l'envoi du `.exe`.

**Finitions**
- Touches modifiables, taille de l'interface, essai sur Steam Deck.
- Plus de contenu pour des captures variées.

### Prix
| Formule | Prix |
|---|---|
| Comparables (gestion ou construction de paquet indépendants) | 15 à 20 € |
| Sortie complète conseillée | **14,99 €** |
| Accès anticipé | 12,99 €, puis 14,99 à 17,99 € à la sortie complète |
| Lancement | 10 à 15 % de remise la première semaine |

Steam prend 30 %, et la TVA ainsi que les prix régionaux réduisent encore la part reçue. Comptez environ 8 à 9 € par vente à 14,99 €. Les ventes dépendent surtout des listes de souhaits accumulées avant la sortie.

---

## 14. Chantiers ouverts

- IA :
  - réduire le temps de marche ;
  - installer plus vite les contrats qui attendent un aménageur ;
  - jouer la Réserve naturelle (voir §6) ;
  - viser les objectifs aujourd'hui ignorés.
- Règle d'égalité d'influence, aujourd'hui tirée au hasard : à décider.
- Influence retirée par un Journaliste rival (1 par minute) : peut-être trop forte.
- Glossaire : l'italique « Pour qui » n'est pas rendu.
- Code mort à nettoyer : `deploy(card, true)`, `unpaid` et `deploiement_gratuit`, toujours utilisés par les tests.
- Fonctionnalités des lots C et D non faites : usure, grands projets, fatigue, synergies.
- Équilibrage complet, puis la feuille de route Steam (§13).
