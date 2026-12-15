extends Label

# Mostra o dia atual no confessionário, tipo "DIA 2/5".
# Atualiza sozinho quando o dia muda.

func _process(_delta: float) -> void:
	text = "DIA %d/%d" % [GameState.current_day, GameState.days_total]
