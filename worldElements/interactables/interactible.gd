extends Node3D
class_name Interactable

const INTERACTABLE_ANTI_MERG_DISPLACEMENT : float = 2
var animationPlayer : AnimationPlayer
var animationToPlay : String  = "rotation"
var audioPlayer : AudioStreamPlayer3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if(!animationPlayer.is_playing() and animationToPlay!=""):
		animationPlayer.play(animationToPlay)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
