extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var button =null
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func start_pressed() -> void:
	button="start"
	$ColorRect.show()
	$ColorRect/Timer.start()
	$ColorRect/AnimationPlayer.play("Fade to black")
	print("start")

func _on_exit_pressed() -> void:

	button="exit"
	$ColorRect.show()
	$ColorRect/Timer.start()
	$ColorRect/AnimationPlayer.play("Fade to black")
	print("end")


func _on_timer_timeout() -> void:
	if button == "start":
		get_tree().change_scene_to_file("res://levels/scene 1 (text).tscn")
	elif button == "exit":
		get_tree().quit()
