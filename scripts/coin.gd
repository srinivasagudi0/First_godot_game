extends Area2D

@onready var game_manager: Node = $"../../GameManager"
const COIN = preload("uid://dauh6je1a1xtw")

func play_coin_sound():
	# used AI for plying some sound after struglling to do it using animationPlayer
	var audio_player = AudioStreamPlayer.new()
	Engine.get_main_loop().root.add_child.call_deferred(audio_player)
	audio_player.stream = COIN
	await audio_player.tree_entered
	audio_player.play()

func _on_body_entered(body: Node2D) -> void:
	game_manager.add_point()
	play_coin_sound()
	queue_free() # delete the scene from the game.
