extends SceneTree
## Réserve naturelle : duel entre deux fichiers de niveaux d'IA (niveau difficile, 50 d'argent), jusqu'à la fin de partie.
## Chaque carte est jouée deux fois, places échangées : A aux places 0 et 2, puis aux places 1 et 3.
## Les 4 stratégies de chaque camp tournent d'une carte à l'autre. Une ligne DUEL|graine|inverse|jour|gagnant (A, B ou -)|rép A|rép B|A à 0|B à 0.
## godot --headless --path game --script res://tests/duel_nature.gd -- --a=res://data/ia_niveaux.json --b=res://data/ia_niveaux_nature.json --graines=201-225

func _init() -> void:
	var args := {}
	for a in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		args[kv[0]] = kv[1] if kv.size() > 1 else ""
	var camps := []
	for c in ["a", "b"]:
		var lu: Array = JSON.parse_string(FileAccess.get_file_as_string(str(args[c])))["niveaux"]["difficile"]["strategies"]
		camps.append(lu.map(func(s):
			var d: Dictionary = s.duplicate(true)
			d["argent_depart"] = 50
			return ModesPartie.strategie(d, "nature")))
	var bornes := str(args["graines"]).split("-")
	var data := ModesPartie.appliquer(GameData.load_all(), "nature")
	var jour_max := int(data["buildings"]["partie"]["jour_max"])
	var objectif := float(data["buildings"]["partie"]["objectif_reputation"])
	var fait := FileAccess.get_file_as_string(str(args["fait"])) if args.has("fait") else ""  # reprise : parties déjà jouées
	for g in range(int(bornes[0]), int(bornes[1]) + 1):
		for inverse in 2:
			if ("DUEL|%d|%d|" % [g, inverse]) in fait:
				continue
			var places := []
			var strats := []
			for i in 4:
				var camp := (i + inverse) % 2
				places.append(camp)
				strats.append(camps[camp][(g + i / 2 * 2 + (g / 2) % 2) % 4])
			var mt := Match.new(data, g, 4, -1, strats, [], "nature")
			while mt.phase == "draft":
				mt.pick_draft(mt.ai_choice())
			while not mt.game_over and mt.day <= jour_max + 1:
				if mt.phase == "day":
					mt.tick(1.0)
				else:
					mt.start_next_day()
			var rep := [0.0, 0.0]
			var zero := [0, 0]
			for i in 4:
				rep[places[i]] += mt.players[i].reputation() / 2.0
				zero[places[i]] += 1 if mt.players[i].reputation() < 1.0 else 0
			var qui := "-"
			if mt.winner >= 0 and mt.players[mt.winner].reputation() >= objectif:
				qui = "AB"[places[mt.winner]]
			print("DUEL|%d|%d|%d|%s|%.1f|%.1f|%d|%d" % [g, inverse, mt.day, qui, rep[0], rep[1], zero[0], zero[1]])
			mt.dispose()
	quit()
