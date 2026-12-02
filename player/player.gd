class_name Player
extends CharacterBody3D

var gameIsOngoing : bool = false
var turningAround : bool =false
@export var turnAroundStrength : float = 0.2
@export var dashStrength : float = 50
var gameManager : GameManager
var deathVFX : DeathVfx = null
var canDash : bool = true
var dashTimer : Timer
var dashing : bool = false
@export var deathVFXScene : PackedScene
var model : PlayerModel
var respawnSFX : AudioStreamPlayer
var dashSFX : AudioStreamPlayer
var jumpSFX : AudioStreamPlayer
var SwipeDectector : SwipeDetector

func _ready() -> void:
	gameManager = get_tree().get_first_node_in_group("gameManager")
	setUpVFX()
	model = $playerModel
	respawnSFX= $respawn
	dashSFX = $dash
	jumpSFX = $jump
	dashTimer = $dashTimer
	model.setHairToRed()
	SwipeDectector = get_node_or_null("SwipeDetector")
	
func _physics_process(delta: float) -> void:
	if(gameIsOngoing):
		if(dashing):
			if(velocity.z>1):
				velocity.z = -dashStrength
			velocity.y -= 1
		elif(!is_on_floor()):
			velocity.y -= 2
		if(is_on_floor()):
			velocity.y += getInputUp()*40
			if(velocity.y>5):
				jumpSFX.play()
		velocity.x = (-(getInputLeft()) + (getInputRight()))*20
		if(canDash && getDashInput()):
			dash()
		if(global_position.z>2):
			gameManager.gameOver()
		elif(global_position.z>=0.5):
			velocity.z = -0.5
		elif(global_position.z<-5):
			velocity.z += 1
		elif(global_position.z<0 and velocity.z>=1):
			velocity.z = 10
		
		move_and_slide()
		if(global_position.z>-0.1 and global_position.z<0.1):
			global_position.z = 0


func _process(delta: float) -> void:
	if(turningAround):
		turnAround()
	if(global_position.z>=0):
		refillDash()

func speedUpRunning():
	var model = $playerModel
	model.speedUpRun()
	
func resetPlayer():
	model.setHairToRed()
	global_position = Vector3(0,0,0)
	velocity = Vector3(0,0,0)
	turningAround =false
	gameIsOngoing = false
	dashing = false
	canDash = true
	setUpVFX()
	respawnSFX.play(0)
	rotate_y(PI)
	model.show()
	
func kill():
	deathVFX.emit()
	model.hide() 
	gameIsOngoing = false
	global_position.z = 0
	
func setUpVFX():
	if(deathVFX!=null):
		deathVFX.free()
	deathVFX = deathVFXScene.instantiate()
	add_child(deathVFX)
	
func getDashInput()->bool:
	if(SwipeDectector.swipingDown):
		return true
	if(Input.get_action_strength("dash")+ Input.get_action_strength("ui_down")):
		return true
	return false	
	
func getInputUp() -> float:
	if(SwipeDectector.swipingUp):
		return true
	if(Input.get_action_strength("ui_up")>0):
		return Input.get_action_strength("ui_up")
	elif(Input.get_action_strength("up")>0):
		return Input.get_action_strength("up")
	else: 
		return 0
		
func getInputLeft() -> float:
	if(SwipeDectector.swipingLeft):
		return true
	if(Input.get_action_strength("ui_left")>0):
		return Input.get_action_strength("ui_left")
	elif(Input.get_action_strength("left")>0):
		return Input.get_action_strength("left")
	else: 
		return 0

func getInputRight() -> float:
	if(SwipeDectector.swipingRight):
		return true
	if(Input.get_action_strength("ui_right")>0):
		return Input.get_action_strength("ui_right")
	elif(Input.get_action_strength("right")>0):
		return Input.get_action_strength("right")
	else: 
		return 0

func turnAround()->void:
	rotate_y(turnAroundStrength)
	if(global_rotation.y==PI or global_rotation.y<= -2):
		global_rotation.y=PI
		turningAround =false
		
func dash()->void:
	canDash = false
	dashing = true
	dashSFX.play()
	model.setHairToBlue()
	velocity.z = -dashStrength
	velocity.y = 0
	dashTimer.start(0.5)
	
func refillDash()->void:
	canDash = true
	model.setHairToRed()

func _on_dash_timer_timeout() -> void:
	dashing = false
