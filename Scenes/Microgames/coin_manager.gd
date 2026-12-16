extends Node2D

var dragged_coin = null

func get_top_coin():
	var query = PhysicsPointQueryParameters2D.new()
	query.position = get_global_mouse_position()
	query.collide_with_areas = true
	
	var results = get_world_2d().direct_space_state.intersect_point(query)
	
	var top_coin = null
	
	for result in results:
		var coin = result.collider
		
		if !coin.is_in_group("coin"):
			continue
			
		if top_coin == null or coin.z_index > top_coin.z_index:
			top_coin = coin
	
	return top_coin
