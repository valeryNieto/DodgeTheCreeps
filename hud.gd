extends CanvasLayer

## Avisa a Main de que el jugador pulsó el botón de empezar.
signal start_game


func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()


func show_game_over():
	show_message("¡Perdiste!")
	# Espera a que termine el MessageTimer.
	await $MessageTimer.timeout

	$Message.text = "¡Esquiva a los bichos!"
	$Message.show()
	# Un temporizador de un solo uso antes de mostrar el botón.
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()


func update_score(score):
	$ScoreLabel.text = str(score)


func _on_start_button_pressed():
	$StartButton.hide()
	start_game.emit()


func _on_message_timer_timeout():
	$Message.hide()
