extends Area2D

signal coin_added
signal coin_removed
var value_total := 0

func _on_body_entered(body: Node2D) -> void:
	pass


func _on_body_exited(body: Node2D) -> void:
	pass

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		var coin = area
		value_total = value_total + coin.value
		print(value_total)
		coin_added.emit()

func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("coin"):
		var coin = area
		value_total = value_total - coin.value
		print(value_total)
		coin_removed.emit()
