extends Node2D

@export var bad_poster: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_affiche_mechant_timer_timeout() -> void:
	
	print(get_parent().current_z_index_posters)
	
	print("spwan bad poster")
	var bad_poster_instance = bad_poster.instantiate()
	bad_poster_instance.position = Vector2(randf_range(100,980),randf_range(100,620))
	bad_poster_instance.rotation = randf_range(-PI/6.0, PI/6.0)
	bad_poster_instance.z_index = get_parent().current_z_index_posters
	get_parent().current_z_index_posters += 1
	get_parent().get_child(2).add_child(bad_poster_instance)
