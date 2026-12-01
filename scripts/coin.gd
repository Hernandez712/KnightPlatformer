extends Area2D

@onready var game_manager = %GameManager
@onready var animation_player = $AnimationPlayer

var collected = false

func _enter_tree():
	# Daftarkan ke group supaya GameManager bisa menghitung total koin di stage ini.
	add_to_group("coins")

func _on_body_entered(_body):
	# Cegah satu koin dihitung dua kali.
	if collected:
		return
	collected = true
	game_manager.add_point()
	animation_player.play("pickup")
