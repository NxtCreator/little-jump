extends CPUParticles2D

@export var drift := Vector2(-60.0, 90.0) # pixels per second: left and down
@export var flake_size := 3.0

func _ready() -> void:
	z_as_relative = false
	z_index = 10 # draw in front of platforms and the player
	local_coords = false # flakes stay where they spawned when the camera moves
	var view = get_viewport_rect().size
	
	amount = 80
	lifetime = 6.0
	preprocess = lifetime # start with the sky already full of snow
	emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	emission_rect_extents = Vector2(view.x * 0.5 + 200.0, 10.0) # a wide, thin strip
	
	direction = drift.normalized()
	spread = 10
	initial_velocity_min = drift.length() * 0.8
	initial_velocity_max = drift.length() * 1.2
	gravity = Vector2.ZERO
	scale_amount_min = flake_size * 0.6
	scale_amount_max = flake_size
	
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0.9)) # start: almost opaque white
	fade.set_color(1, Color(1, 1, 1, 0.0)) # end : fully transparent
	color_ramp = fade
	emitting = true


func _process(delta: float) -> void:
	var cam :=  get_viewport().get_camera_2d()
	if cam:
		var view := get_viewport_rect().size
		# site along the top edge of whatever the camera is looking at,
		# nudged right so the leftward drift still fills the whole screeb
		global_position = cam.get_screen_center_position() + Vector2(180.0, -view.y * 0.5 - 20.0)
