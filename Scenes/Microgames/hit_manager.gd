extends Node2D

func get_top_asset():
	var query = PhysicsPointQueryParameters2D.new()
	query.position = get_global_mouse_position()
	query.collide_with_areas = true
	
	var results = get_world_2d().direct_space_state.intersect_point(query)
	
	var top_asset = null
	
	for result in results:
		var object = result.collider
			
		if top_asset == null or object.z_index > top_asset.z_index:
			top_asset = object
	
	return top_asset
