extends Node2D
var car_scene := preload("res://Scenes/Car_G.tscn")
var score: int

func _ready() -> void:
	Global.game_over = false
	$Timers/CarTimer.wait_time = Global.car_concentration
	print($Timers/CarTimer.wait_time)

func _on_finish_body_entered(body: Node2D) -> void:
	call_deferred("change_scene")
	Global.car_concentration -= 0.05
	Global.score = score
	var character = body as CharacterBody2D
	if character:
		print("é dento")

func change_scene():
	get_tree().change_scene_to_file("res://Scenes/Menu.tscn")

func _on_car_timer_timeout() -> void:
	var car = car_scene.instantiate() as Area2D
	var pos_marker = $Objects/CarSpawn.get_children().pick_random() as Marker2D
	car.position = pos_marker.position
	$Objects/Temp.add_child(car)
	car.connect("body_entered", go_to_title)
	
func go_to_title(_body):
	Global.game_over = true
	Global.car_concentration = 0.6
	call_deferred("change_scene")
	print("CHAMA O SAMU CARAIO")


func _on_timer_game_timeout() -> void:
	score += 1
	$CanvasLayer/Label.text = "Score: " + str(score)
