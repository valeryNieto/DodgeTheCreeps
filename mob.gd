extends RigidBody2D


func _ready():
	# Elige al azar una de las tres animaciones: fly, swim o walk.
	var mob_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	$AnimatedSprite2D.animation = mob_types.pick_random()
	$AnimatedSprite2D.play()


func _on_visible_on_screen_notifier_2d_screen_exited():
	# El enemigo se borra cuando sale de la pantalla.
	queue_free()
