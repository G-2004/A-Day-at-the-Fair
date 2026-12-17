extends Node

var music_volume := 1.0
var sfx_volume := 1.0
var master_volume := 1.0

func update_master_volume(new_volume):
	master_volume = new_volume
	
	AudioServer.set_bus_volume_linear(
	AudioServer.get_bus_index("Master"),
	master_volume)
	
func update_music_volume(new_volume):
	music_volume = new_volume
	
	AudioServer.set_bus_volume_linear(
	AudioServer.get_bus_index("Music"),
	music_volume)

func update_sfx_volume(new_volume):
	sfx_volume = new_volume
	
	AudioServer.set_bus_volume_linear(
	AudioServer.get_bus_index("SFX"),
	sfx_volume)
	
##############################################
func play_get_low():
	$GetLow_msc.play()

func play_engine_01():
	var db = randi_range(-28, -35)
	$Engine01_sfx.volume_db = db
	$Engine01_sfx.play()
func stop_engine_01():
	$Engine01_sfx.stop()

func play_paper_rip():
	var x = randi_range(1, 3)
	var db = randi_range(-28, -35)
	match x:
		1:
			$PaperRip01_sfx.volume_db = db
			play_paper_rip_01()
		2:
			$PaperRip02_sfx.volume_db = db
			play_paper_rip_02()
		3:
			$PaperRip03_sfx.volume_db = db
			play_paper_rip_03()
		_:
			play_paper_rip_01()

func play_paper_rip_01():
	$PaperRip01_sfx.play()
func play_paper_rip_02():
	$PaperRip02_sfx.play()
func play_paper_rip_03():
	$PaperRip03_sfx.play()
func play_pop():
	$Pop_sfx.play()
func play_duck_quack_01():
	$DuckQuack01_sfx.play()
func play_duck_quack_02():
	$DuckQuack02_sfx.play()
func play_duck_quack_03():
	$DuckQuack03_sfx.play()
func play_duck_quack_04():
	$DuckQuack04_sfx.play()
func play_duck_quack_05():
	$DuckQuack05_sfx.play()
func play_duck_quack_06():
	$DuckQuack06_sfx.play()
func play_duck_quack_07():
	$DuckQuack07_sfx.play()
func play_duck_quack_08():
	$DuckQuack08_sfx.play()


func play_duck_quack():
	var x = randi_range(1, 8)
	match x:
		1:
			play_duck_quack_01()
		2:
			play_duck_quack_02()
		3:
			play_duck_quack_03()
		4:
			play_duck_quack_04()
		5:
			play_duck_quack_05()
		6:
			play_duck_quack_06()
		7:
			play_duck_quack_07()
		8:
			play_duck_quack_08()
		_:
			play_duck_quack_01()

func play_coin_pickup():
	var x = randi_range(1, 3)
	match x:
		1:
			play_coin_pickup_01()
		2:
			play_coin_pickup_02()
		3:
			play_coin_pickup_03()
		_:
			play_coin_pickup_01()

func play_coin_pickup_01():
	$CoinPickup01_sfx.play()
func play_coin_pickup_02():
	$CoinPickup02_sfx.play()
func play_coin_pickup_03():
	$CoinPickup03_sfx.play()
	
func play_pong_bounce():
	var x = randi_range(1, 3)
	match x:
		1:
			play_pong_bounce_01()
		2:
			play_pong_bounce_02()
		3:
			play_pong_bounce_03()
		_:
			play_pong_bounce_01()
			
func play_pong_bounce_01():
	$PongBounce01_sfx.play()
func play_pong_bounce_02():
	$PongBounce02_sfx.play()
func play_pong_bounce_03():
	$PongBounce03_sfx.play()
	
func play_mg_win():
	$MGWin_sfx.play()
func play_mg_loss():
	$MGLoss_sfx.play()
