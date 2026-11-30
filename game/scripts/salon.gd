class_name Salon
extends Control
## Salon multijoueur : héberger ou rejoindre une partie, voir les joueurs, lancer.

signal retour

var reseau: Reseau
var champ_pseudo: LineEdit
var champ_adresse: LineEdit
var champ_port: LineEdit
var _adresses_texte := ""
var liste: VBoxContainer
var statut: Label
var choix: Control
var attente: Control
var bouton_lancer: Button
var case_ia: CheckBox
var case_difficile: CheckBox
var case_nature: CheckBox
var bouton_inviter: Button


func _init(r: Reseau) -> void:
	reseau = r
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)


func _ready() -> void:
	theme = UiTokens.build_theme()
	var fond := TextureRect.new()
	fond.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	fond.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	fond.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fond.texture = load("res://assets/bd/menu_fond.jpg")
	add_child(fond)
	var quitter := func():
		reseau.quitter()
		retour.emit()
	var f := Composants.fenetre(Vector2(640, 0), "Plusieurs filiales, une seule vallée", "Multijoueur", quitter)
	add_child(f["racine"])
	var v: VBoxContainer = f["corps"]
	v.add_child(_texte("Votre nom"))
	champ_pseudo = LineEdit.new()
	champ_pseudo.text = SteamZoo.pseudo.left(16) if SteamZoo.actif and SteamZoo.pseudo != "" else "Directeur"
	champ_pseudo.max_length = 16
	v.add_child(champ_pseudo)

	choix = VBoxContainer.new()
	choix.add_theme_constant_override("separation", 10)
	v.add_child(choix)
	# Par Steam : ni adresse ni port, les amis rejoignent par invitation (relais de Steam)
	if SteamZoo.actif:
		var steam_b := Composants.bouton("Créer un salon Steam", "BoutonPrincipal")
		steam_b.custom_minimum_size.y = 42
		steam_b.pressed.connect(_heberger_steam)
		choix.add_child(steam_b)
		choix.add_child(_texte("Vos amis Steam vous rejoignent par invitation, ou par « Rejoindre la partie » sur votre nom dans leur liste d'amis. Pas d'adresse ni de port à régler.", true))
		choix.add_child(_texte("Ou par adresse IP"))
	var ligne_h := HBoxContainer.new()
	ligne_h.add_theme_constant_override("separation", 8)
	choix.add_child(ligne_h)
	var heberger := Composants.bouton("Héberger une partie", "BoutonPrincipal")
	heberger.custom_minimum_size.y = 42
	heberger.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heberger.pressed.connect(_heberger)
	ligne_h.add_child(heberger)
	var l_port := Composants.label("Port UDP")
	l_port.add_theme_font_override("font", UiTokens.police_corps(700))
	ligne_h.add_child(l_port)
	champ_port = LineEdit.new()
	champ_port.text = str(Reseau.PORT)
	champ_port.max_length = 5
	champ_port.custom_minimum_size.x = 90
	ligne_h.add_child(champ_port)
	choix.add_child(_texte("Le jeu essaie d'ouvrir le port tout seul sur votre box (UPnP). Sinon, redirigez ce port UDP vers ce PC dans la box ; si la box impose une plage de ports (IP partagée), redirigez un port de la plage vers ce port-ci et donnez « adresse:port » à vos amis. Autre solution : un réseau privé comme Tailscale.", true))
	choix.add_child(_texte("Ou rejoindre : adresse de l'hôte"))
	var ligne := HBoxContainer.new()
	ligne.add_theme_constant_override("separation", 8)
	choix.add_child(ligne)
	champ_adresse = LineEdit.new()
	champ_adresse.placeholder_text = "ex. 82.65.10.21 ou 82.65.10.21:27777"
	champ_adresse.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ligne.add_child(champ_adresse)
	var rejoindre := Composants.bouton("Rejoindre", "BoutonPrincipal")
	rejoindre.pressed.connect(_rejoindre)
	ligne.add_child(rejoindre)

	attente = VBoxContainer.new()
	attente.add_theme_constant_override("separation", 10)
	attente.visible = false
	v.add_child(attente)
	attente.add_child(_texte("Joueurs"))
	liste = VBoxContainer.new()
	attente.add_child(liste)
	bouton_inviter = Composants.bouton("Inviter des amis (Steam)", "BoutonSecondaire")
	bouton_inviter.custom_minimum_size.y = 38
	bouton_inviter.visible = false
	bouton_inviter.pressed.connect(func(): reseau.inviter_amis())
	attente.add_child(bouton_inviter)
	case_ia = CheckBox.new()
	case_ia.text = "Compléter jusqu'à 4 joueurs avec des IA"
	case_ia.button_pressed = true
	attente.add_child(case_ia)
	case_difficile = CheckBox.new()
	case_difficile.text = "IA difficiles"
	attente.add_child(case_difficile)
	case_nature = CheckBox.new()
	case_nature.text = "Réserve naturelle (terrain non modifiable, ni Terrassier ni Paysagiste)"
	case_nature.tooltip_text = "Un animal ne s'installe que là où son motif existe déjà sur la carte. Décoché : partie classique."
	attente.add_child(case_nature)
	bouton_lancer = Composants.bouton("Lancer la partie", "BoutonPrincipal")
	bouton_lancer.custom_minimum_size.y = 42
	bouton_lancer.pressed.connect(func(): reseau.lancer(case_ia.button_pressed, case_difficile.button_pressed,
		"nature" if case_nature.button_pressed else "course"))
	attente.add_child(bouton_lancer)

	statut = _texte("", true)
	statut.add_theme_color_override("font_color", UiTokens.NEGATIF)
	v.add_child(statut)
	f["pied_boite"].visible = true
	var retour_b := Composants.bouton("‹ Retour au menu", "BoutonSecondaire")
	retour_b.custom_minimum_size.y = 40
	retour_b.pressed.connect(quitter)
	f["pied"].add_child(retour_b)
	var esp := Control.new()
	esp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	f["pied"].add_child(esp)
	# Tous les joueurs doivent avoir la même version : ce code se compare d'un coup d'œil.
	var ver := Composants.label("Version du jeu : %s" % Reseau.version_jeu().left(6).to_upper(), "TexteSecondaire")
	ver.add_theme_font_override("font", UiTokens.police_mono(500))
	ver.add_theme_font_size_override("font_size", 12)
	ver.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	ver.tooltip_text = "Doit être identique chez tous les joueurs (même fichier .exe)."
	f["pied"].add_child(ver)
	reseau.liste_changee.connect(_actualiser)
	reseau.coupure.connect(func(t):
		statut.text = t
		reseau.quitter()
		choix.visible = true
		attente.visible = false)


func _texte(t: String, long := false) -> Label:
	if not long:
		return Composants.titre_section(t)
	var l := Composants.paragraphe(t, 13, UiTokens.TEXTE_2)
	l.custom_minimum_size.x = 590
	return l


func _heberger() -> void:
	reseau.pseudo = champ_pseudo.text.strip_edges()
	var p := int(champ_port.text) if champ_port.text.strip_edges().is_valid_int() else 0
	if p < 1024 or p > 65535:
		statut.text = "Port invalide : choisissez un nombre entre 1024 et 65535."
		return
	var err := reseau.heberger(p)
	statut.text = err
	if err != "":
		return
	choix.visible = false
	attente.visible = true
	var adresses: Array = Array(IP.get_local_addresses()).filter(func(a): return "." in a and not a.begins_with("127.") and not a.begins_with("169.254"))
	var ipv6: Array = Array(IP.get_local_addresses()).filter(func(a): return ":" in a and (a.begins_with("2") or a.begins_with("3")))
	statut.add_theme_color_override("font_color", UiTokens.TEXTE_SECONDAIRE)
	_adresses_texte = "En attente de joueurs (port %d).
Réseau local ou Tailscale : %s" % [p, ", ".join(adresses)]
	if not ipv6.is_empty():
		_adresses_texte += "
IPv6 (si vos amis l'ont aussi) : [%s]:%d" % [ipv6[0], p]
	statut.text = _adresses_texte + "
Ouverture du port sur la box…"
	reseau.ouvrir_box(func(publique: String, erreur: String):
		if not is_instance_valid(statut):
			return
		if erreur == "":
			statut.text = _adresses_texte + "
Port ouvert sur la box. Adresse à donner par Internet : %s%s" % [publique, "" if p == Reseau.PORT else ":%d" % p]
		else:
			statut.text = _adresses_texte + "
Ouverture automatique impossible (%s) : redirigez le port à la main ou utilisez Tailscale." % erreur)


func _heberger_steam() -> void:
	reseau.pseudo = champ_pseudo.text.strip_edges()
	statut.add_theme_color_override("font_color", UiTokens.TEXTE_SECONDAIRE)
	statut.text = "Création du salon Steam…"
	choix.visible = false
	var err: String = await reseau.heberger_steam()
	if err != "":
		statut.add_theme_color_override("font_color", UiTokens.NEGATIF)
		statut.text = err
		choix.visible = true
		return
	attente.visible = true
	bouton_inviter.visible = true
	statut.text = "Salon Steam ouvert. Invitez vos amis : ils apparaîtront ici en rejoignant."
	reseau.inviter_amis()


## Invitation Steam acceptée (main._invitation_steam) : rejoint le salon de l'ami.
func rejoindre_par_steam(lobby: int) -> void:
	if not is_node_ready():
		await ready
	reseau.pseudo = champ_pseudo.text.strip_edges()
	statut.add_theme_color_override("font_color", UiTokens.TEXTE_SECONDAIRE)
	statut.text = "Connexion au salon Steam de votre ami…"
	choix.visible = false
	var err: String = await reseau.rejoindre_steam(lobby)
	if err != "":
		statut.add_theme_color_override("font_color", UiTokens.NEGATIF)
		statut.text = err
		choix.visible = true
		return
	attente.visible = true
	case_ia.visible = false
	case_difficile.visible = false
	case_nature.visible = false
	bouton_lancer.visible = false


func _rejoindre() -> void:
	if champ_adresse.text.strip_edges() == "":
		statut.text = "Indiquez l'adresse de l'hôte."
		return
	reseau.pseudo = champ_pseudo.text.strip_edges()
	var err := reseau.rejoindre(champ_adresse.text.strip_edges())
	statut.add_theme_color_override("font_color", UiTokens.TEXTE_SECONDAIRE if err == "" else UiTokens.NEGATIF)
	var lu := Reseau.lire_adresse(champ_adresse.text)
	statut.text = err if err != "" else "Connexion à %s, port %d…" % [lu[0], int(lu[1])]
	if err == "":
		_attendre_reponse(str(lu[0]), int(lu[1]))
		choix.visible = false
		attente.visible = true
		case_ia.visible = false
		case_difficile.visible = false
		case_nature.visible = false
		bouton_lancer.visible = false


## Sans réponse de l'hôte au bout de 12 s, on dit quoi vérifier (ENet n'abandonne qu'après une trentaine de secondes).
func _attendre_reponse(adresse: String, port: int) -> void:
	await get_tree().create_timer(12.0).timeout
	if not is_instance_valid(statut) or not attente.visible or reseau.est_hote or not reseau.joueurs.is_empty():
		return
	statut.text = "Toujours aucune réponse de %s (port %d). Vérifiez l'adresse et le port donnés par l'hôte, que son salon est ouvert, et que vous avez la même version du jeu (code en bas à droite)." % [adresse, port]


func _actualiser() -> void:
	for c in liste.get_children():
		c.queue_free()
	for j in reseau.joueurs:
		var ligne := PanelContainer.new()
		ligne.add_theme_stylebox_override("panel", UiTokens.panneau(UiTokens.PAPIER, 8, 2, 8, false))
		var l := Composants.label(str(j["pseudo"]) + ("  ·  hôte" if j["id"] == 1 else ""))
		l.add_theme_font_override("font", UiTokens.police_corps(700))
		l.add_theme_font_size_override("font_size", 15)
		ligne.add_child(l)
		liste.add_child(ligne)
	if not reseau.est_hote:
		statut.text = "Connecté. L'hôte lancera la partie."
	bouton_lancer.disabled = reseau.joueurs.size() < 2
