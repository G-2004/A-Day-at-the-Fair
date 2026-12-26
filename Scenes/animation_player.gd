extends Node

func cover_screen():
	$WipeAnimation.frame = 0
	$WipeAnimation.play("cover")

	await $WipeAnimation.animation_finished

func hold_screen():
	$WipeAnimation.frame = 0
	$WipeAnimation.play("hold")

	await $WipeAnimation.animation_finished

	#Used to be a simple timer but was advancing while paused
	var hold_time := 1.0
	while hold_time > 0:
		if !is_inside_tree():
			return
		if !get_tree().paused:
			hold_time -= get_process_delta_time()
		await get_tree().process_frame

func reveal_screen():
	$WipeAnimation.frame = 0
	$WipeAnimation.play("reveal")

	await $WipeAnimation.animation_finished
