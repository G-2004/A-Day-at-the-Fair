extends HSlider

func _ready():
	var master_volume = AudioManager.master_volume
	value = master_volume * 100

func _on_value_changed(new_volume: float):
	var adjusted_volume = (new_volume / 100)
	AudioManager.update_master_volume(adjusted_volume)
	SaveManager.save_data()
	$FillClipper.size.x = 96 * (new_volume/100)
