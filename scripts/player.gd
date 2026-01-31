extends Node2D

@export var speed = 1000
var screen_size
var sides_acc = 4000
var up_velocity = 500

var velocity = Vector2.ZERO
var sol_y

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	var depart = Vector2.ZERO
	sol_y = 3*screen_size.y/4
	depart.x = screen_size.x/2
	depart.y = sol_y
	position = depart

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var is_moving_side = false
	var is_moving_vertical = false
	
	if Input.is_action_pressed("move_up"):
		$AnimatedSprite2D.animation = "échelle"
		velocity.y = -up_velocity
		is_moving_vertical = true
	if Input.is_action_pressed("move_down") and position.y != sol_y:
		$AnimatedSprite2D.animation = "échelle"
		velocity.y = up_velocity * 2
		is_moving_vertical = true
		
	if Input.is_action_pressed("move_right") and (position.y == sol_y or (position.y >= sol_y / 2 and velocity.y > 0)):
		$AnimatedSprite2D.animation = "walk droite"
		velocity.x += sides_acc * delta
		is_moving_side = true
	if Input.is_action_pressed("move_left") and (position.y == sol_y or (position.y >= sol_y / 2 and velocity.y > 0)):
		$AnimatedSprite2D.animation = "walk gauche"
		velocity.x -= sides_acc * delta
		is_moving_side = true
	
	if(is_moving_side) :
		#velocity = velocity.normalized() * speed
		velocity = velocity.limit_length(speed)
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		velocity.x *= 0.8
	if(is_moving_vertical) :
		$AnimatedSprite2D.play()
	else :
		velocity.y = 0
		$AnimatedSprite2D.stop()

	position += velocity * delta
	var taillescene = Vector2.ZERO
	taillescene.y = sol_y
	taillescene.x = screen_size.x
	position = position.clamp(Vector2.ZERO, taillescene)
