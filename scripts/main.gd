extends Node2D

@export var obstacle_scene: PackedScene
@onready var spawn_timer: Timer = $SpawnTimer



var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spawn_timer_timeout() -> void:
	spawn_timer.wait_time = randf_range(1.2, 5)
	spawn_timer.start()
	
	var obstacle = obstacle_scene.instantiate()
	obstacle.position = $SpawnPoint.position
	obstacle.connect("dodged", on_dodge)
	obstacle.connect("bonked", on_bonked)
	add_child(obstacle)
	

func on_dodge():
	score += 1
	$ScoreLabel.text = "Score : " + str(score)

func on_bonked():
	$GameOverLabel.show()
	spawn_timer.stop()
	$RestartTimer.start()
	$Background.autoscroll = Vector2.ZERO
	

func _on_restart_timer_timeout() -> void:
	get_tree().reload_current_scene()
