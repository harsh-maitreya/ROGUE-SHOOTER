extends Area2D
@export var ammo = 2

#func on_body_entered(body):
	#if body.name == "Player":
		#player_data.Ammo += ammo
		#queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_data.Ammo += ammo
		queue_free()


func _on_timer_timeout():
	queue_free()
