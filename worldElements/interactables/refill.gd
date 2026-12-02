class_name Refill
extends Interactable

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	animationToPlay = "rotation"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)

func actOnCollision(body: Node3D)-> void:
	if(body is Player):
		body.refillDash()
		body.sfxManager.playRefillGemSFX()
		hide()
		queue_free()
	elif(body is Spike):
		global_position.y += INTERACTABLE_ANTI_MERG_DISPLACEMENT * 1.5
	elif(body is BaseBox or body is DirtBox):
		global_position.y += INTERACTABLE_ANTI_MERG_DISPLACEMENT
