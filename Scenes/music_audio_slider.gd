extends HSlider

func _ready():
	var music_volume = AudioManager.music_volume
	value = music_volume * 100

func _on_value_changed(new_volume: float):
	var adjusted_volume = (new_volume / 100)
	AudioManager.update_music_volume(adjusted_volume)
	SaveManager.save_data()
	print(new_volume)
	$FillClipper.size.x = 96 * (new_volume/100)
