extends Controllable_CharacterBody


@onready var sprite = $AnimatedSprite2D
var direction : Vector2
@export var max_speed : int = 120
var friction : int = 600
var accel : int = 700

func handle_controlled(_delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down")
	if direction:
		velocity = velocity.move_toward(direction * max_speed, max_speed * accel)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction)
		
	move_and_slide()
	animation()
	

func handle_uncontrolled(_delta: float) -> void:
	sprite.frame = 0


func animation():
	if direction:
		if direction.x > 0 and direction.y == 0:
			sprite.play("Walking - Left_Right")
			sprite.flip_h = false
		elif direction.x < 0 and direction.y == 0:
			sprite.play("Walking - Left_Right")
			sprite.flip_h = true
		elif direction.y < 0:
			sprite.play("Walking - Back")
			sprite.flip_h = false
		elif direction.y > 0:
			sprite.play("Walking - Forward")
			sprite.flip_h = false
	else: 
		sprite.frame = 0
