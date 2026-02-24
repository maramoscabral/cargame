extends Control

func _ready() -> void:
	if Global.game_over == true:
		$Label2.text = 'GAME OVER'
	else:
		$Label2.text = 'High Score:' + str(Global.score)
	
	
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("confirm") == true:
		get_tree().change_scene_to_file("res://Scenes/game.tscn")
