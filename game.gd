extends Node2D
var tfnum: int = 0

@onready var victory_sfx: AudioStreamPlayer2D = $victorySFX

#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("tfnumdebug"):
		#tfnum += 1

signal updateBanana
signal playerVictoryTrigger

func tfcollected():
	emit_signal("updateBanana")
	tfnum += 1 
	print("Fragments Collected:", tfnum)
	if tfnum >= 10:
		victory() 
		emit_signal("playerVictoryTrigger")

func victory():
	print("victory triggered")
	victory_sfx.play()
	
