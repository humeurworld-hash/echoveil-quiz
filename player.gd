
extends CharacterBody2D

# --- MOVEMENT SETTINGS ---
# These are the numbers that control how Forme feels.
# Tweak them and hit Play to see the difference.

const SPEED = 250.0        # How fast Forme runs (pixels per second)
const JUMP_FORCE = -350.0  # How high Forme jumps (negative = up)
const GRAVITY = 980.0      # How fast Forme falls (pixels per second squared)


# --- THIS RUNS EVERY FRAME (60 times per second) ---
# "delta" is the time since the last frame.
# We multiply by delta so movement is smooth regardless of framerate.

func _physics_process(delta: float) -> void:
	
	# --- GRAVITY ---
	# If Forme is in the air, pull him down
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	
	# --- JUMPING ---
	# If the player presses jump AND Forme is on the ground, go up
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE
	
	# --- LEFT / RIGHT MOVEMENT ---
	# Get which direction the player is pressing (-1 = left, 1 = right, 0 = nothing)
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction:
		# Moving — set horizontal speed
		velocity.x = direction * SPEED
	else:
		# Not moving — slow down (friction)
		velocity.x = move_toward(velocity.x, 0, SPEED * 0.3)
	
	# --- APPLY MOVEMENT ---
	# This one line does ALL the physics: moves Forme, handles collisions,
	# figures out if he's on the floor, stops him from going through walls.
	# Godot does the hard work for you.
	move_and_slide()
