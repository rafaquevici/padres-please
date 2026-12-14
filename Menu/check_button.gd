extends CheckButton

func _ready() -> void:
	# O jogo usa tela cheia exclusiva, então precisa checar os dois modos de tela cheia.
	var modo := DisplayServer.window_get_mode()
	set_pressed_no_signal(
		modo == DisplayServer.WINDOW_MODE_FULLSCREEN
		or modo == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
	)

func _on_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
