extends Node2D

func _ready():
	$anim.play("Active")
	await get_tree().create_timer(0.6).timeout
	queue_free()
