extends Node2D

var is_affiche_down = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	is_affiche_down = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#visible = not is_affiche_down
	pass

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "area_gentil" and z_index < area.get_parent().z_index:
		is_affiche_down = true
		print("touched")
		modulate = Color(0.5,0.5,0.5)
		#queue_free()
	
