extends Node2D
@onready var textbox: CanvasLayer = $Textbox


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.unlocked:
		$AnimatedSprite2D3.play()
		$AnimatedSprite2D3/StaticBody2D5.queue_free()
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.name == "player":
		Global.xTownPos = 568
		Global.yTownPos = 71
		get_tree().change_scene_to_file("res://scenes/town.tscn")


func _on_area_2d_body_entered2(body: CharacterBody2D) -> void:
	if body.name == "player":
		if Global.key2 and !Global.unlocked:
			Global.unlocked = true
			$AnimatedSprite2D3.play()
			$AnimatedSprite2D3/StaticBody2D5.queue_free()
			textbox.queue_text("You used up your key!")
		elif Global.unlocked:
			pass
		else:
			textbox.queue_text("You need a special key to unlock this door! Maybe a certain merchant has it...")


func _on_area_2d_6_body_entered(body: CharacterBody2D) -> void:
	if body.name == "player":
		if Global.hasBoat:
			body.visible = false
			body.queue_free()
			$Textbox.visible = false
			$Sprite2D.visible = true
			$AnimationPlayer.play("boat")
			$Timer.start()
		else:
			textbox.queue_text("Come back when you have a boat!")


func _on_timer_timeout() -> void:
	print("EWMN")
	get_tree().change_scene_to_file("res://scenes/final.tscn")
