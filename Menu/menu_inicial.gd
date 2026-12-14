extends Control

@onready var botoes_principais: VBoxContainer = %BotoesPrincipais
@onready var opcoes: VBoxContainer = %Opcoes
@onready var musica: AudioStreamPlayer = $Musica

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	# Quando a música acaba, começa de novo.
	musica.finished.connect(musica.play)
	_mostrar_menu_principal()

func _mostrar_menu_principal() -> void:
	botoes_principais.visible = true
	opcoes.visible = false

func _on_InciarJogo_pressed() -> void:
	# Mostra o tutorial antes; o botão COMEÇAR do tutorial é que inicia o jogo.
	PauseMenu.mostrar_tutorial_de_inicio()

func _on_Opcoes_pressed() -> void:
	botoes_principais.visible = false
	opcoes.visible = true

func _on_Saida_pressed() -> void:
	get_tree().quit()

func _on_voltar_pressed() -> void:
	_mostrar_menu_principal()
