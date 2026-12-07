extends AnimatedSprite2D
var can = false
@onready var textbox: CanvasLayer = $"../Textbox"
var msg = ""
var enabled = false
var correct = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if can and Input.is_action_just_pressed("text"):
		if correct: 
			textbox.queue_text("Correct!")
			Global.flowersCollected += 1
			$DingSoundEffect1.play()
		else:
			textbox.queue_text("WRONG!")
			$"../player".hurt_player(20, self)
		$".".play('flicked')
	if !enabled:
		$Sprite2D.visible = false
		can = false

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.name == "player" and enabled:
		if textbox.text_queue.size() <= 0 and textbox.label.text == "":
			textbox.queue_text("The lever whispers to you: " + msg)
		$Sprite2D.visible = true
		can = true

func _on_area_2d_body_exited(body: CharacterBody2D) -> void:
	if body.name == "player":
		$Sprite2D.visible = false
		can = false
