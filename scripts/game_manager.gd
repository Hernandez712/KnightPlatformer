extends Node

var score = 0
var total_coins = 0

@onready var score_label = $ScoreLabel

# Timer untuk menampilkan pesan sementara di label (mis. saat Finish masih terkunci).
var message_timer = Timer.new()

func _ready():
	# Semua koin sudah masuk group "coins" (lihat coin.gd) sebelum _ready ini jalan.
	total_coins = get_tree().get_nodes_in_group("coins").size()
	message_timer.one_shot = true
	message_timer.timeout.connect(_update_label)
	add_child(message_timer)
	_update_label()

func add_point():
	score += 1
	_update_label()

func has_all_coins() -> bool:
	return score >= total_coins

func show_message(text: String, duration := 2.0):
	score_label.text = text
	message_timer.start(duration)

func _update_label():
	score_label.text = "You collected " + str(score) + "/" + str(total_coins) + " coins."
