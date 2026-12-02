extends Node3D
class_name Interactable

const INTERACTABLE_ANTI_MERG_DISPLACEMENT : float = 2
var animationPlayer : AnimationPlayer
var animationToPlay : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animationPlayer = $AnimationPlayer

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(animationToPlay!="" and !animationPlayer.is_playing()):
		animationPlayer.play(animationToPlay)
