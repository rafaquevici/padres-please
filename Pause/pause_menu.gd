extends CanvasLayer

# Menu de pausa. Fica como Autoload, então funciona em qualquer cena do jogo.
# P ou ESC abre e fecha.

# Cenas onde o jogo não pode ser pausado.
const CENAS_SEM_PAUSA := [
	"res://Menu/MenuInicial.tscn",
	"res://Tela_fim/tela_fim.tscn",
]

@onready var raiz: Control = $Raiz
@onready var principal: VBoxContainer = $Raiz/Principal
@onready var tutorial: VBoxContainer = $Raiz/Tutorial
@onready var tela_cheia: CheckButton = %TelaCheia
@onready var volume: HSlider = %Volume

var pausado: bool = false
var mouse_mode_anterior: Input.MouseMode = Input.MOUSE_MODE_VISIBLE

# true quando o tutorial foi aberto pelo INICIAR JOGO (antes da partida começar).
var tutorial_de_inicio: bool = false
var botao_comecar: Button


func _ready() -> void:
	# Precisa continuar funcionando com o jogo pausado.
	process_mode = Node.PROCESS_MODE_ALWAYS
	raiz.visible = false
	_criar_botao_comecar()


# Cria o botão COMEÇAR copiando o VOLTAR do tutorial (mesmo visual).
# Ele só aparece quando o tutorial é aberto pelo INICIAR JOGO.
func _criar_botao_comecar() -> void:
	var voltar: Button = $Raiz/Tutorial/VoltarTutorial
	botao_comecar = voltar.duplicate(0)  # 0 = sem copiar as conexões do VOLTAR
	botao_comecar.name = "Comecar"
	botao_comecar.text = "COMEÇAR"
	botao_comecar.visible = false
	tutorial.add_child(botao_comecar)
	tutorial.move_child(botao_comecar, voltar.get_index())
	botao_comecar.pressed.connect(_on_comecar_pressed)


# Chamado pelo menu inicial quando aperta INICIAR JOGO.
func mostrar_tutorial_de_inicio() -> void:
	tutorial_de_inicio = true
	botao_comecar.visible = true
	principal.visible = false
	tutorial.visible = true
	raiz.visible = true


func _fechar_tutorial_de_inicio() -> void:
	tutorial_de_inicio = false
	botao_comecar.visible = false
	raiz.visible = false


func _on_comecar_pressed() -> void:
	_fechar_tutorial_de_inicio()
	GameState.start_game()


func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and not event.echo):
		return
	if event.physical_keycode != KEY_P and event.physical_keycode != KEY_ESCAPE:
		return

	# No tutorial de início, ESC volta pro menu inicial.
	if tutorial_de_inicio:
		if event.physical_keycode == KEY_ESCAPE:
			_fechar_tutorial_de_inicio()
		get_viewport().set_input_as_handled()
		return

	if not pausado:
		pausar()
	elif tutorial.visible:
		_mostrar_principal()
	else:
		continuar()
	get_viewport().set_input_as_handled()


func pausar() -> void:
	var cena := get_tree().current_scene
	if cena == null or cena.scene_file_path in CENAS_SEM_PAUSA:
		return
	# Se o jogo já está pausado por outro motivo (transição de dia, fim de jogo), não mexe.
	if get_tree().paused:
		return

	pausado = true
	get_tree().paused = true
	mouse_mode_anterior = Input.mouse_mode
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_atualizar_opcoes()
	_mostrar_principal()
	raiz.visible = true


func continuar() -> void:
	pausado = false
	raiz.visible = false
	get_tree().paused = false
	Input.mouse_mode = mouse_mode_anterior


# Faz o volume e a tela cheia mostrarem o estado atual (podem ter mudado no menu inicial).
func _atualizar_opcoes() -> void:
	var bus := AudioServer.get_bus_index("Master")
	if AudioServer.is_bus_mute(bus):
		volume.set_value_no_signal(0.0)
	else:
		volume.set_value_no_signal(db_to_linear(AudioServer.get_bus_volume_db(bus)))

	var modo := DisplayServer.window_get_mode()
	tela_cheia.set_pressed_no_signal(
		modo == DisplayServer.WINDOW_MODE_FULLSCREEN
		or modo == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
	)


func _mostrar_principal() -> void:
	principal.visible = true
	tutorial.visible = false


func _on_continuar_pressed() -> void:
	continuar()


func _on_tutorial_pressed() -> void:
	principal.visible = false
	tutorial.visible = true


func _on_voltar_tutorial_pressed() -> void:
	if tutorial_de_inicio:
		_fechar_tutorial_de_inicio()
	else:
		_mostrar_principal()


func _on_sair_pressed() -> void:
	get_tree().quit()
