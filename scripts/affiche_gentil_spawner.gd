extends Node2D

@export var good_poster : PackedScene

var child_gentil_affiche_placholder
var placeholder_rotation_range = PI / 6
var placeholder_rotation = 0
var player_node
var player_range = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	child_gentil_affiche_placholder = get_node("/root/main/player_layer/affiche_placeholder")
	player_node = get_node("/root/main/player_layer/player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var u = get_global_mouse_position() - player_node.position
	u = u.limit_length(player_range)
	
	child_gentil_affiche_placholder.position = player_node.position + u
	placeholder_rotation = sin(Engine.get_frames_drawn() * delta * 5.0) * placeholder_rotation_range
	child_gentil_affiche_placholder.rotation = placeholder_rotation
	
	if Input.is_action_just_pressed("ui_left_click"):
		print("good poster at ", child_gentil_affiche_placholder.position)
		var good_poster_instance = good_poster.instantiate()
		good_poster_instance.position = child_gentil_affiche_placholder.position
		good_poster_instance.rotation = placeholder_rotation
		good_poster_instance.z_index = get_parent().current_z_index_posters
		get_parent().current_z_index_posters += 1
		get_parent().get_child(2).add_child(good_poster_instance)


		

		
