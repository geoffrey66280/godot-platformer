extends Node2D


func _on_body_entered(body: Node2D) -> void:
	Data.coins += 1
	queue_free()
