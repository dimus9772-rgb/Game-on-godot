extends Node2D

var is_dragging = false
var drag_offset = Vector2()

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				# Check if mouse is over the circle
				var mouse_pos = get_global_mouse_position()
				var circle_pos = $Circle.global_position
				var distance = mouse_pos.distance_to(circle_pos)
				var radius = 37.6563  # Same as in CollisionShape2D
				
				if distance <= radius:
					is_dragging = true
					drag_offset = circle_pos - mouse_pos
			else:
				is_dragging = false

func _process(delta):
	if is_dragging:
		var mouse_pos = get_global_mouse_position()
		$Circle.position = mouse_pos + drag_offset
