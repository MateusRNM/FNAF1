extends Control

var staticFinished = false
var menuTimer = 0.0

func _process(delta):
	if(staticFinished):
		$static.modulate.a -= 0.01
		if(menuTimer >= 8):
			set_process(false)
			var mainMenu = load("res://scenes/menu.tscn")
			get_parent().add_child(mainMenu.instantiate())
			queue_free()
		else:
			menuTimer += delta

func _on_static_sound_finished():
	staticFinished = true
