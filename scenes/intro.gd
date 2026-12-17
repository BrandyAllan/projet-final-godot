extends Node2D


func _ready() -> void:
	# Fond provisoire de l'introduction
	RenderingServer.set_default_clear_color(Color("#17172B"))

	# Lecture de l'introduction
	await Dialogue.jouer("intro_2050")

	# Passage vers les années 2000
	if GameState.a_drapeau("intro_terminee"):
		Transition.aller_vers("res://scenes/carte.tscn")
	else:
		push_error("Vérifie intro_2050 et pose_drapeau dans dialogues.json.")
