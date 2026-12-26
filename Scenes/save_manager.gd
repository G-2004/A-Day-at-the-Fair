extends Node

var config = ConfigFile.new()

func _ready():
	load_data()
	
func save_data():
	config.set_value("Audio", "MasterVolume", AudioManager.master_volume)
	config.set_value("Audio", "MusicVolume", AudioManager.music_volume)
	config.set_value("Audio", "SfxVolume", AudioManager.sfx_volume)
	config.save("user://save.cfg")


func load_data():
	var error = config.load("user://save.cfg")

	if error != OK:
		return

	AudioManager.update_master_volume(
		config.get_value("Audio", "MasterVolume", 1.0)
	)
	AudioManager.update_music_volume(
		config.get_value("Audio", "MusicVolume", 1.0)
	)
	AudioManager.update_sfx_volume(
		config.get_value("Audio", "SfxVolume", 1.0)
	)
