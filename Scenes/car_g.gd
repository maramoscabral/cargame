extends Area2D

var direction = Vector2.LEFT
var speed = 100
var color = [
	preload("res://graphics/cars/green.png"),
	preload("res://graphics/cars/red.png"),
	preload("res://graphics/cars/yellow.png")
	]

#Direção do carro:
func _ready() -> void:
	if position.x < 0:
		direction = Vector2.RIGHT
		$Sprite2D.flip_h = true
	$Sprite2D.texture = color.pick_random()

#Velocidade do carro:
func _process(_delta: float) -> void:
	position += direction * speed * _delta

#Destruicao de carros para limpeza de memória:
func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	$CarDestruction.stop()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_car_destruction_timeout() -> void:
	queue_free()
