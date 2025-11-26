extends Node
@onready var points_label: Label = %PointsLabel
@export var hearts : Array[Node]


var points =0
var lives = 3




func decrease_health():
	lives -= 1
	print(lives)
	
	# Folosește hearts.size() în loc de 3
	for h in hearts.size():
		if h < lives:
			hearts[h].show()
		else:
			hearts[h].hide()
	
	if lives == 0:
		get_tree().reload_current_scene()
func add_point():
	points +=1
	print (points)
	points_label.text = "Points: " + str( points)


func _on_resume_pressed() -> void:
	pass # Replace with function body.
