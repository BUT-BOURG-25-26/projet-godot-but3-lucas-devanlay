extends Node
class_name SFXManager
var respawnSFX : AudioStreamPlayer
var dashSFX : AudioStreamPlayer
var jumpSFX : AudioStreamPlayer
var berryCollectSFX : AudioStreamPlayer
var refillGem_01_SFX : AudioStreamPlayer
var refillGem_02_SFX : AudioStreamPlayer
var theoSFX : AudioStreamPlayer
var dirtBreakLongSFX : AudioStreamPlayer
var dirtBreakShortSFX : AudioStreamPlayer
var springSFX : AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	respawnSFX = $respawn
	jumpSFX = $jump
	dashSFX = $dash
	berryCollectSFX = $berryCollect
	refillGem_01_SFX = $refillGem_01
	refillGem_02_SFX = $refillGem_02
	theoSFX = $theo
	dirtBreakLongSFX = $dirtBreakingLong
	dirtBreakShortSFX = $dirtBreakingShort
	springSFX = $spring

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func playJumpSFX():
	jumpSFX.play(0)
	
func playRespawnSFX():
	respawnSFX.play(0)
	
func playDashSFX():
	dashSFX.play(0)
	
func playBerryCollectSFX():
	berryCollectSFX.play(0)
	
func playRefillGemSFX():
	if(randf_range(0,1) >= 0.5):
		refillGem_01_SFX.play(0)
	else:
		refillGem_02_SFX.play(0)

func playTheoSFX():
	theoSFX.play(0)

func playDirtBreakLongSFX():
	dirtBreakLongSFX.play(0)

func playDirtBreakShortSFX():
	dirtBreakShortSFX.play(0)
	
func playSpringSFX():
	springSFX.play(0)
