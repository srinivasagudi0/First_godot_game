extends Area2D

@onready var timer: Timer = $Timer
const DEATH = preload("uid://ca4gk1ada4tf6")



func play_death_sound():
	# used AI for plying some sound after struglling to do it using animationPlayer
	var audio_player = AudioStreamPlayer.new()
	Engine.get_main_loop().root.add_child.call_deferred(audio_player)
	audio_player.stream = DEATH
	await audio_player.tree_entered
	audio_player.play()
 

func _on_body_entered(body):
	play_death_sound()
	print("You Died!")
	Engine.time_scale = 0.2
	body.get_node("CollisionShape2D").queue_free()
	timer.start()



func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
