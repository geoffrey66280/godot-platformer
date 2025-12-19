extends CharacterBody2D

var direction: float = 0
const speed = 100.0
const jump_velocity = -400.0
var jump_direction: float = 0.0
var can_move: bool = true

@onready var move_state_machine = $animation/AnimationTree.get("parameters/MoveStateMachine/playback")
@onready var animation_tree: AnimationTree = $animation/AnimationTree

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if can_move:
		get_user_input()
		move()
		animate()
	
func move():
	direction = Input.get_action_strength("forward") - Input.get_action_strength("backward")
	velocity.x = direction * speed
	move_and_slide()

func get_user_input():
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
		animation_tree.set("parameters/JumpOneShot/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
	
	
func animate():
	if direction:
		move_state_machine.travel("Move")
		animation_tree.set("parameters/MoveStateMachine/Move/blend_position", direction)
		animation_tree.set("parameters/MoveStateMachine/Idle/blend_position", direction)
		animation_tree.set('parameters/JumSpace1d/blend_position', direction)
	else:
		move_state_machine.travel("Idle")


func _on_kill_zone_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	can_move = false
	get_tree().call_deferred("reload_current_scene")
