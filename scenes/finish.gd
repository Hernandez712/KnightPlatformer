extends Area2D

## Scene yang dimuat saat player masuk ke Finish.
@export_file("*.tscn") var next_scene_path: String = "res://scenes/menu.tscn"
## Kalau aktif, player baru boleh lanjut setelah semua koin di stage ini diambil.
@export var require_all_coins: bool = false

@onready var game_manager = %GameManager

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# Hanya player (CharacterBody2D) yang boleh memicu Finish.
	if not (body is CharacterBody2D):
		return

	if require_all_coins and not game_manager.has_all_coins():
		game_manager.show_message("Collect all coins first! (%d/%d)" % [game_manager.score, game_manager.total_coins])
		return

	get_tree().change_scene_to_file(next_scene_path)
