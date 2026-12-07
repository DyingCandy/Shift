extends Controllable

signal lever_pulled
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var object : Node2D
var activated = false

func _ready() -> void:
	lever_pulled.connect(object.activated)

func handle_controlled(_delta: float) -> void:
	if Input.is_action_just_pressed("activate") and activated == false:
		lever_pulled.emit()
		activated = true
		animated_sprite_2d.play("default")

func handle_uncontrolled(_delta: float) -> void:
	pass
