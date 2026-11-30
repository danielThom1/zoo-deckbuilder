extends SceneTree
## Réserve naturelle : pour chaque IA, le parc choisi, les motifs du marché qui y sont (terrain exact) et si un plan
## d'enclos existe pour eux. Sert à voir pourquoi un motif « dans le parc » n'y trouve pas sa place.
## godot --headless --path game --script res://tests/dbg_plan.gd -- --graine=352491 [--jour=2]

func _init() -> void:
	var graine := 352491
	var jour := 2
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--graine="):
			graine = int(a.trim_prefix("--graine="))
		elif a.begins_with("--jour="):
			jour = int(a.trim_prefix("--jour="))
	var data := ModesPartie.appliquer(GameData.load_all(), "nature")
	var strategies: Array = JSON.parse_string(FileAccess.get_file_as_string("res://data/ia_niveaux.json"))["niveaux"]["difficile"]["strategies"]
	var mt := Match.new(data, graine, 4, -1, strategies.slice(0, 4).map(func(s): return ModesPartie.strategie(s, "nature")), [], "nature")
	while mt.phase == "draft":
		mt.pick_draft(mt.ai_choice())
	while mt.day < jour and not mt.game_over:
		if mt.phase == "day":
			mt.tick(0.5)
		else:
			mt.start_next_day()
	for j in 4:
		var ai: AIController = mt.ais[j]
		var g: GameState = mt.players[j]
		print("IA %d : parc %s, entrée %s, taille_zoo %s" % [j, ai.zoo_rect, ai.entrance, ai.strat.get("taille_zoo")])
		for d in g.market_contracts:
			var poses := []
			for v in g.pattern_variants(d):
				for y in range(ai.zoo_rect.position.y, ai.zoo_rect.end.y):
					for x in range(ai.zoo_rect.position.x, ai.zoo_rect.end.x):
						var ok := true
						for cell in v:
							var px: int = x + cell[0]
							var py: int = y + cell[1]
							if not ai.zoo_rect.has_point(Vector2i(px, py)) or GameMap.TERRAINS[g.map.get_t(px, py)] != cell[2]:
								ok = false
								break
						if ok:
							poses.append(Vector2i(x, y))
			var pe: Dictionary = ai._compute_plan(d, Rect2i(), Rect2i(), true)
			print("      avec eau : %s" % ("oui " + str(pe["interior"]) if not pe.is_empty() else "non"))
			print("   %-12s motif dans le parc : %d pose(s) %s | plan %s | près du camp %s" % [d["id"], poses.size(), str(poses.slice(0, 3)),
				"oui" if not ai._plan_enclosure(d).is_empty() else "non", ai._natural_fit(d)])
	quit()
