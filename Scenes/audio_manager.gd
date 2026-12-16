extends Node

func play_pop():
	$Pop_sfx.play()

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
	
func play_mg_win():
	$MGWin_sfx.play()
func play_mg_loss():
	$MGLoss_sfx.play()
