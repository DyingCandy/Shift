extends CharacterBody2D

@export var speed : int = 200
var accel : int = 100
@export var is_soul_controlled : bool = true
@onready var player: CharacterBody2D = $"."
@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D

@onready var phantom_camera_2d: PhantomCamera2D = $"../PhantomCamera2D"

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D

@export var max_distance : float = 500

var target_time: float = 0.3
var time_elapsed: float = 0.0

func _ready() -> void:
	pass

func find_nearest_shiftables(): 
	var shiftable_enemies = get_tree().get_nodes_in_group("Shiftable")
	var nearest_shiftable : Node = null
	var min_distance_squared : float = max_distance * max_distance
	
	for shiftable in shiftable_enemies:
		if not "global_position" in shiftable:
			continue
		
		var distance_squared = global_position.distance_squared_to(shiftable.global_position)
		if distance_squared < min_distance_squared:
			min_distance_squared = distance_squared
			nearest_shiftable = shiftable
			print(nearest_shiftable)
	return nearest_shiftable
	
	

func shift():
	if find_nearest_shiftables() != null and is_soul_controlled == true:
		sprite_2d.hide()
		is_soul_controlled = false
		global_position = find_nearest_shiftables().global_position
		phantom_camera_2d.follow_target = find_nearest_shiftables()
		find_nearest_shiftables().is_controlled = true
		print(find_nearest_shiftables())

func _physics_process(delta: float) -> void:
	#Movement
	
	if is_soul_controlled == true:
		time_elapsed += delta
		cpu_particles_2d.emitting = true
		collision_shape_2d.disabled = false
		var direction = Input.get_vector("left", "right", "up", "down")
		if direction:
			velocity = direction * speed
		else:
			velocity.x = move_toward(velocity.x, 0, accel)
			velocity.y = move_toward(velocity.y, 0, accel)
			
		move_and_slide()
	elif is_soul_controlled == false:
		cpu_particles_2d.emitting = false
		collision_shape_2d.disabled = true
	
	
	#Shifting
	if Input.is_action_just_pressed("shift") and time_elapsed >= target_time:
		shift()
		time_elapsed = 0
	

func soul_controlled(new_position : Vector2):
	global_position = new_position
	phantom_camera_2d.follow_target = player
	sprite_2d.show()
	is_soul_controlled = true
