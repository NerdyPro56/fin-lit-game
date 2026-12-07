extends Node

var flowersCollected = 0
var money = 100 #100
var invested = 0
var boatDebt = 0

var hasBoat = false
var hasFruits = false
var employed = false

var chest1 = false
var chest2 = false
var blackFirst = true
var ranchFirst = true
var bankFirst = true

var blacksmithTimes = 0
var ranchTimes = 0
var bankTimes = 0

var xTownPos = -20
var yTownPos = 420

var killed = 0

var done1 = false

var health = 100
var damage = 20

var key1 = false
var key2 = false

var unlocked = false

func reset_data() -> void:
	flowersCollected = 0
	money = 100
	invested = 0
	boatDebt = 0

	hasBoat = false
	hasFruits = false
	employed = false

	chest1 = false
	chest2 = false
	
	blackFirst = true
	ranchFirst = true
	bankFirst = true

	blacksmithTimes = 0
	ranchTimes = 0
	bankTimes = 0

	xTownPos = -20
	yTownPos = 420

	killed = 0

	done1 = false

	health = 100
	damage = 20

	key1 = false
	key2 = false

	unlocked = false
