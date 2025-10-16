extends Area2D

const SPEED = 400

var scored = false

signal dodged
signal bonked

func _physics_process(delta: float) -> void:
	position.x -= SPEED * delta 
	
	if global_position.x < 163 && !scored:
		emit_signal("dodged")
		scored = true
	
	
	if global_position.x < -10:
		queue_free() 


func _on_body_entered(body: Node2D) -> void:
	emit_signal("bonked")
