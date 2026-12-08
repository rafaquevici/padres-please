extends Node

@onready var music: AudioStreamPlayer = $Music
@onready var tiro: AudioStreamPlayer = $tiro
@onready var corrente: AudioStreamPlayer = $corrente

func play_music(is_playing: bool):
	if is_playing:
		if not music.playing:
			music.play()
	else:
		music.stop()

func play_tiro():
	tiro.play()

func play_corrente(is_playing: bool):
	if is_playing and not corrente.playing:
		corrente.play()
	elif not is_playing and corrente.playing:
		corrente.stop()
