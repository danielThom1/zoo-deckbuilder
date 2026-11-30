extends SceneTree
## Combien de motifs du marché tiennent tels quels dans chaque emplacement de parc possible (Réserve naturelle).
func _init():
	var graine := 569942
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--graine="):
			graine = int(a.trim_prefix("--graine="))
	var data := ModesPartie.appliquer(GameData.load_all(), "nature")
	var strategies: Array = JSON.parse_string(FileAccess.get_file_as_string("res://data/ia_niveaux.json"))["niveaux"]["difficile"]["strategies"]
	var mt := Match.new(data, graine, 4, -1, strategies.slice(0, 4).map(func(s): return ModesPartie.strategie(s, "nature")), [], "nature")
	while mt.phase == "draft":
		mt.pick_draft(mt.ai_choice())
	var ai: AIController = mt.ais[0]
	var fit := ai._pattern_fit_maps()
	print("marché : ", fit.map(func(f): return f["def"]["id"]))
	var m := mt.players[0].map
	var camp_c := Vector2(m.camp.get_center())
	for size in [Vector2i(22, 16), Vector2i(16, 22), Vector2i(26, 18), Vector2i(18, 26)]:
		var meilleurs := []
		for y in range(1, m.h - size.y - 1, 2):
			for x in range(1, m.w - size.x - 1, 2):
				var r := Rect2i(Vector2i(x, y), size)
				if r.intersects(m.camp.grow(2)):
					continue
				var zone := r.grow(-2)
				var dedans := []
				for f in fit:
					var b := 99
					for yy in range(zone.position.y, zone.end.y - 2):
						for xx in range(zone.position.x, zone.end.x - 2):
							b = mini(b, f["best"][yy * m.w + xx])
					if b == 0:
						dedans.append(f["def"]["id"])
				var sc := ai._zoo_score(r, camp_c, fit)
				meilleurs.append([dedans.size(), sc, r, dedans])
		meilleurs.sort_custom(func(p, q): return p[0] > q[0] or (p[0] == q[0] and p[1] < q[1]))
		print("taille %s : max %d motifs ; meilleurs %s" % [size, meilleurs[0][0], meilleurs.slice(0, 3).map(func(e): return "%d %s note %s dist %d" % [e[0], e[3], "INF" if e[1] == INF else str(roundi(e[1])), roundi(camp_c.distance_to(Vector2(e[2].get_center())))])])
	quit()
