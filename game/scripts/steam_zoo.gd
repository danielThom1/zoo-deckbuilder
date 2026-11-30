class_name SteamZoo
## Intégration Steam, étape 1 (30/11/2026) : démarrage et succès. Couche optionnelle : sans Steam, sans l'extension
## GodotSteam (game/addons/godotsteam) ou tant que data/steam.json ne l'active pas, rien ne change et le jeu reste
## jouable hors Steam ; les succès restent notés localement par Statistiques.
## - data/steam.json : "app_id" (480 = Spacewar, le jeu de test de Valve, en attendant le vrai numéro), "actif" (false
##   tant que le jeu n'a pas son propre numéro : sinon un testeur qui a Steam ouvert apparaîtrait « en train de jouer à
##   Spacewar »). --steam force l'activation pour les essais, --sans-steam la coupe.
## - Succès : chaque id de Statistiques.SUCCES devient un succès Steam ZL_<ID EN MAJUSCULES> (à déclarer dans
##   Steamworks avec ces noms). Au démarrage, les succès déjà obtenus localement sont recopiés vers Steam.
## Rien ici ne touche à la partie : ni règle, ni hasard (replays et multijoueur inchangés).

const FICHIER := "res://data/steam.json"

static var actif := false
static var app_id := 0
static var pseudo := ""
static var _steam: Object = null


## Appelé au démarrage (main._ready). Sans effet si Steam est absent ou désactivé.
static func demarrer() -> void:
	if actif or _steam != null:
		return
	var args := OS.get_cmdline_user_args()
	if "--sans-steam" in args or not Engine.has_singleton("Steam"):
		return
	var conf: Variant = JSON.parse_string(FileAccess.get_file_as_string(FICHIER)) if FileAccess.file_exists(FICHIER) else null
	if not conf is Dictionary:
		return
	if not bool(conf.get("actif", false)) and not "--steam" in args:
		return
	var s := Engine.get_singleton("Steam")
	if not s.isSteamRunning():
		print("Steam : client non lancé, jeu hors Steam.")
		return
	app_id = int(conf.get("app_id", 480))
	# embed_callbacks = true : l'extension traite elle-même les rappels de Steam à chaque image
	var r: Dictionary = s.steamInitEx(app_id, true)
	if int(r.get("status", 1)) != 0:
		print("Steam : démarrage impossible (%s), jeu hors Steam." % str(r.get("verbal", r)))
		return
	_steam = s
	actif = true
	pseudo = str(s.getPersonaName())
	print("Steam : connecté (application %d, %s)." % [app_id, pseudo])
	recopier_succes()


## Nom du succès dans Steamworks pour un id de Statistiques.SUCCES (« premiere » → « ZL_PREMIERE »).
static func nom_succes(id: String) -> String:
	return "ZL_" + id.to_upper()


## Un succès vient d'être obtenu (Statistiques.bilan_fin).
static func debloquer(id: String) -> void:
	if not actif:
		return
	var nom := nom_succes(id)
	var etat: Dictionary = _steam.getAchievement(nom)
	if not bool(etat.get("ret", false)):
		print("Steam : succès %s inconnu dans Steamworks." % nom)
		return
	if not bool(etat.get("achieved", false)):
		_steam.setAchievement(nom)
		_steam.storeStats()


## Succès obtenus avant Steam (ou sur une autre machine hors Steam) : recopiés une fois au démarrage.
static func recopier_succes() -> void:
	if not actif:
		return
	Statistiques.charger()
	var envoyes := 0
	for id in Statistiques.donnees.get("succes", {}):
		var nom := nom_succes(str(id))
		var etat: Dictionary = _steam.getAchievement(nom)
		if bool(etat.get("ret", false)) and not bool(etat.get("achieved", false)):
			_steam.setAchievement(nom)
			envoyes += 1
	if envoyes > 0:
		_steam.storeStats()
