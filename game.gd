extends Node2D
var tfnum: int = 0



signal updateBanana

func tfcollected():
	emit_signal("updateBanana")
	tfnum += 1 
	print("Fragments Collected:", tfnum)
	
