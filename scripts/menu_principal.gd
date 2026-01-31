extends Control

var first_level
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	first_level = preload("res://main.tscn")


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_packed(first_level)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
