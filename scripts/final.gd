extends Node2D
@onready var textbox: CanvasLayer = $Textbox
var ne = false
@onready var a: AnimatedSprite2D = $Sprite2D
@onready var b: AnimatedSprite2D = $Sprite2D2
@onready var c: AnimatedSprite2D = $Sprite2D3
@onready var d: AnimatedSprite2D = $Sprite2D4
var oewjn = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.flowersCollected = 2
	$Textbox/RevealTimer.wait_time = 0.01
	$Textbox.CHAR_READ_RATE = 0.01
	$Textbox/TextboxContainer/MarginContainer/HBoxContainer/Label2.label_settings.font_size = 38

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.flowersCollected == 3:
		Global.flowersCollected += 1
		textbox.queue_text("So you've finally found it...")
		textbox.queue_text("The final Ghost Lilly...")
		textbox.queue_text("With all of them combined you will be able to dispel all monsters and save your village once and for all")
		textbox.queue_text("I won't stop you. As long as you prove yourself worthy, your adventure will be complete.")
		textbox.queue_text("I will ask a series of questions. You must flick the lever that has the correct answer.")
		textbox.queue_text("If you do, you survive, otherwise, you will be struck with lightning!")
		textbox.queue_text("Ready? START!")
	if textbox.text_queue.size() <= 0 and textbox.label.text == "" and !ne and Global.flowersCollected == 4:
		a.enabled = true
		b.enabled = true
		c.enabled = true
		d.enabled = true
		ne = true
		textbox.queue_text("Maya's hourly rate is $15 and she worked 20 hours ($300 total), but her direct deposit is only for $245. Why is there a $55 difference? Find the lever!")
		b.correct = true
		a.msg = "The bank charged her a mandatory monthly checking account fee."
		b.msg = "Taxes and deductions (such as FICA and income tax) were subtracted from her gross pay to arrive at her net pay."
		c.msg = "Her employer accidentally shorted her hours for the first week of work."
		d.msg = "She earned overtime pay which is taxed at a separate 100% rate."
	if Global.flowersCollected == 5:
		Global.flowersCollected += 1
		textbox.queue_text("Jordan starts a new summer job and is handed a Form W-4. What is the primary purpose of filling out a W-4 form when you start a new job?")
		a.correct = false
		b.correct = false
		c.correct = true
		d.correct = false
		a.msg = "To report the total income you earned from all your previous jobs combined."
		b.msg = "To register for your employer's health insurance and dental benefits."
		c.msg = "To tell your employer how much federal income tax to withhold from each of your paychecks."
		d.msg = "To sign up and contribute to a 401(k) retirement plan."
	if Global.flowersCollected == 7:
		Global.flowersCollected += 1
		textbox.queue_text("Alex takes home $2,000 a month after taxes and decides to use the 50/30/20 budgeting rule. How much money should Alex set aside each month for wants")
		a.correct = false
		b.correct = false
		c.correct = true
		d.correct = false
		a.msg = "$1,000"
		b.msg = "$400"
		c.msg = "$600"
		d.msg = "$200"
	if Global.flowersCollected == 9:
		Global.flowersCollected += 1
		textbox.queue_text("Sam just got their own apartment and wants to build an emergency fund. Why is having a dedicated emergency fund so critical for financial wellness?")
		a.correct = false
		b.correct = true
		c.correct = false
		d.correct = false
		a.msg = "It automatically boosts your credit score by 100 points every month."
		b.msg = "It prevents you from going into high-interest debt when unexpected expenses like car repairs or medical bills pop up."
		c.msg = "It is legally required by federal law for anyone holding a checking account."
		d.msg = "It guarantees a higher annual return than investing in the stock market."
	if Global.flowersCollected == 11:
		Global.flowersCollected += 1
		textbox.queue_text("Which action will have the most negative impact on a credit score?")
		a.correct = true
		b.correct = false
		c.correct = false
		d.correct = false
		a.msg = "Consistently missing or making late payments on credit cards or loan bills."
		b.msg = "Checking your own personal credit report once a year."
		c.msg = "Keeping an active credit card with a high limit that you rarely use."
		d.msg = "Paying off your entire credit card balance in full every single month."
	if Global.flowersCollected == 13:
		Global.flowersCollected += 1
		textbox.queue_text("If Logan and Jamie invests in the same amount but Logan invests much earlier, why will Logan make more money by 65?")
		a.correct = false
		b.correct = false
		c.correct = false
		d.correct = true
		a.msg = "Younger investors get access to exclusive high-yield stocks that are illegal for adults over 30 to buy."
		b.msg = "Jamie will face a government penalty fee for waiting until age 35 to invest."
		c.msg = "Logan is exempt from paying capital gains taxes because he started as a teenager."
		d.msg = "Time allows Logan’s returns to earn their own returns over a much longer period through compound interest."
	if Global.flowersCollected == 15:
		Global.flowersCollected += 1
		textbox.queue_text("How much does Liam and the insurance company pay for an accident where deductible is $500 and total bill is $2,100?")
		a.correct = false
		b.correct = false
		c.correct = true
		d.correct = false
		a.msg = "Liam pays $2,100 out-of-pocket; the insurance company pays $0."
		b.msg = "Liam pays $0 out-of-pocket; the insurance company pays the full $2,100."
		c.msg = "Liam pays $500 (the deductible) and his insurance company covers the remaining $1,600."
		d.msg = "Liam pays $1,600 out-of-pocket and his insurance company pays $500."
	if Global.flowersCollected == 17 and !oewjn:
		oewjn = true
		textbox.queue_text("Well done you have proven yourself worthy...")
		$Timer.start()


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/end.tscn")
