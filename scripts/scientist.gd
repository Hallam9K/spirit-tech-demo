extends CharacterBody2D

@export var possessionID = 0
@export var texture = Image

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var camera_2d: Camera2D = $Camera2D
@onready var interactable: Area2D = $interactable
@onready var possessable: Node2D = $possessable
@onready var possess_sfx: AudioStreamPlayer2D = $PossessSFX
@onready var unpossess_sfx: AudioStreamPlayer2D = $UnpossessSFX

const SPEED = 100.0
const JUMP_VELOCITY = -200.0

var blockPossession: bool = false

func _ready() -> void:
	if texture:
		sprite_2d.texture = texture
	
	possessable.interact_label.hide()
	possessable.camera.enabled = false
	interactable.interact = _on_interact
	
	add_to_group("player")

func _input(event: InputEvent) -> void:
	if (Input.is_action_just_pressed("interact") and Game.currentPossessedID == possessionID):
		unpossess_sfx.play()
		Game.currentPossessedID = 0
		possessable.camera.enabled = false
		interactable.isInteractable = true
		print("no longer possessed!!")

func _on_interact():
	if Game.currentPossessedID != possessionID and interactable.isInteractable:
		if sprite_2d.is_pixel_opaque(get_local_mouse_position()):
			possess_sfx.play()
			Game.currentPossessedID = possessionID
			possessable.camera.enabled = true
			interactable.isInteractable = false
			print("possessed!!")

func _process(_delta: float) -> void:
	if Game.currentPossessedID != possessionID and interactable.isInteractable:
		if sprite_2d.is_pixel_opaque(get_local_mouse_position()):
			possessable.interact_label.text = "Possess"
			possessable.interact_label.show()
		else:
			possessable.interact_label.hide()
	else:
		possessable.interact_label.hide()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Game.currentPossessedID != possessionID:
		velocity.x *= 0
		move_and_slide()
		return
	
	# Handle jump.
	if Input.is_action_just_pressed("move_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if (direction > 0):
		sprite_2d.flip_h = false
	elif (direction < 0):
		sprite_2d.flip_h = true
	
	move_and_slide()
