extends Node
class_name SFXManager

var respawnSFX : AudioStreamPlayer
var dashSFX : AudioStreamPlayer
var jumpSFX : AudioStreamPlayer
var berryCollectSFX : AudioStreamPlayer
var theoSFX : AudioStreamPlayer
var refillGem_01_SFX : AudioStreamPlayer
var refillGem_02_SFX : AudioStreamPlayer
var refillGem_03_SFX : AudioStreamPlayer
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
	refillGem_03_SFX = $refillGem_03
	theoSFX = $theo
	dirtBreakLongSFX = $dirtBreakingLong
	dirtBreakShortSFX = $dirtBreakingShort
	springSFX = $spring

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func playJumpSFX() -> void:
	jumpSFX.play(0)
	
func playRespawnSFX() -> void:
	respawnSFX.play(0)
	
func playDashSFX()-> void:
	dashSFX.play(0)
	
func playBerryCollectSFX()-> void:
	berryCollectSFX.play(0)

func playTheoSFX()-> void:
	theoSFX.play(0)
	
func playRefillGemSFX()-> void:
	var randomeFloat : float = randf_range(0,3)
	if( randomeFloat < 1 ):
		refillGem_01_SFX.play(0)
	elif( randomeFloat < 2 ):
		refillGem_02_SFX.play(0)
	else:
		refillGem_03_SFX.play(0)

func playDirtBreakLongSFX()-> void:
	dirtBreakLongSFX.play(0)

func playDirtBreakShortSFX()-> void:
	dirtBreakShortSFX.play(0)
	
func playSpringSFX()-> void:
	springSFX.play(0)
