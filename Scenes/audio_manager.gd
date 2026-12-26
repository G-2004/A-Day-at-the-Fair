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

var music_pitch := 1.0

func set_pitch_msc(pitch):
	music_pitch = pitch
	$GetLow_msc.pitch_scale = music_pitch

func play_get_low():
	$GetLow_msc.play()
	
#########################
func stop_all_sfx():
	for sfx in get_children():
		if sfx is AudioStreamPlayer:
			if sfx.bus == "SFX":
				sfx.stop()

func play_chunk():
	$Chunk01_sfx.play()
	
func play_struggle(override = 0):
	var x = randi_range(1, 4)
	if override != 0:
		x = override
	match x:
		1: 
			play_struggle_01()
		2: 
			play_struggle_02()
		3: 
			play_struggle_03()
		4: 
			play_struggle_04()
		_: 
			play_struggle_01()

func play_struggle_01():
	$Struggle01_sfx.play()

func play_struggle_02():
	$Struggle02_sfx.play()

func play_struggle_03():
	$Struggle03_sfx.play()

func play_struggle_04():
	$Struggle04_sfx.play()
	
func play_clop():
	var x = randi_range(1, 8)
	match x:
		1: 
			play_clop_01()
		2: 
			play_clop_02()
		3: 
			play_clop_03()
		4: 
			play_clop_04()
		5: 
			play_clop_05()
		6: 
			play_clop_06()
		7: 
			play_clop_07()
		8: 
			play_clop_09()
		_: 
			play_clop_01()

func play_clop_01():
	$Clop01_sfx.play()

func play_clop_02():
	$Clop02_sfx.play()

func play_clop_03():
	$Clop03_sfx.play()

func play_clop_04():
	$Clop04_sfx.play()

func play_clop_05():
	$Clop05_sfx.play()

func play_clop_06():
	$Clop06_sfx.play()

func play_clop_07():
	$Clop07_sfx.play()

func play_clop_09():
	$Clop09_sfx.play()
	
func play_click_pause():
	var click = $Click01_sfx.duplicate()
	click.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(click)
	click.play()
	
func play_click():
	var x = randi_range(1, 2)
	match x:
		1:
			play_click_01()
		2:
			play_click_02()
		_:
			play_click_01()
			
func play_click_01():
	$Click01_sfx.play()
func play_click_02():
	$Click02_sfx.play()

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
