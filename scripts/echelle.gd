extends Node2D
@export var speed = 400
var screen_size
var player_node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	var depart = Vector2.ZERO
	depart.x = screen_size.x/2
	depart.y = 3*screen_size.y/4
	position = depart
	player_node = get_node("/root/main/player_layer/player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x = player_node.position.x
	rotation = -player_node.velocity.x / player_node.speed * 0.5
	pass
