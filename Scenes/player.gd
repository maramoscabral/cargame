extends CharacterBody2D
var direction := Vector2(1,1)
var speed := 100

#Codigo das direcoes
func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left","right","up","down")
	velocity = direction * speed
	animation()
	move_and_slide()


#Codigo das animacoes
func animation():
	if direction:
		if direction.x !=0:
			$AnimatedSprite2D.play("left")
			$AnimatedSprite2D.flip_h = direction.x > 0
		else:
			$AnimatedSprite2D.play("up" if direction.y <0 else "down")
	else:
		$AnimatedSprite2D.animation = "down"
		$AnimatedSprite2D.stop()
