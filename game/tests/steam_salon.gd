extends SceneTree
## Steam, étape 2 : crée un salon Steam réservé aux amis et y héberge (numéro de test 480), puis le quitte.
## Steam doit être lancé. godot --headless --path game --script res://tests/steam_salon.gd -- --steam

func _initialize() -> void:
	SteamZoo.demarrer()
	if not SteamZoo.actif:
		print("STEAM|inactif (client non lancé ou --steam absent)")
		quit()
		return
	var r := Reseau.new()
	r.name = "Reseau"
	root.add_child(r)
	r.pseudo = SteamZoo.pseudo
	var err: String = await r.heberger_steam()
	print("STEAM|hebergement '%s' salon %d hote %s joueurs %s pair %s" % [err, r.lobby_steam, r.est_hote, r.joueurs, r.multiplayer.multiplayer_peer])
	if err == "":
		var s := Engine.get_singleton("Steam")
		print("STEAM|membres %d proprietaire %s version %s" % [s.getNumLobbyMembers(r.lobby_steam), s.getLobbyOwner(r.lobby_steam), s.getLobbyData(r.lobby_steam, "version")])
	r.quitter()
	print("STEAM|salon quitte")
	quit()
