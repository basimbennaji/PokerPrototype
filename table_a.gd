extends CSGCombiner3D

# Reference the camera child of this specific table
@onready var table_camera: Camera3D = $Camera3D

func interact() -> void:
	# 1. Find the player in the scene
	var player = get_tree().get_first_node_in_group("player")
	
	if player:
		# 2. Stop player movement and look logic [cite: 2, 21]
		player.can_move = false 
		player.release_mouse() # Uses your function from proto_controller.gd
		
		# 3. Activate this table's specific camera
		table_camera.make_current()
		
		print("Now viewing table: ", name)
