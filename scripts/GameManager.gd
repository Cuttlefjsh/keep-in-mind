extends Node

@onready var Game = get_tree().current_scene

var matchTimer = Timer.new()
var flipTimer = Timer.new()
var card1
var card2

var current_level = 1
var pairs_found = 0

var levels: Dictionary = {
	1: {"pairs": 2, "side_size": 222, "columns": 2, "add_seconds": 15},
	2: {"pairs": 4, "side_size": 222, "columns": 4, "add_seconds": 25},
	3: {"pairs": 6, "side_size": 188, "columns": 4, "add_seconds": 35},
	4: {"pairs": 8, "side_size": 188, "columns": 4, "add_seconds": 45},
	5: {"pairs": 10, "side_size": 128, "columns": 5, "add_seconds": 55},
	6: {"pairs": 12, "side_size": 128, "columns": 6, "add_seconds": 55}
}

var level_settings

func _ready():
	#await get_tree().process_frame
	matchLevel()
	setupTimers()
	
func matchLevel():
	if current_level <= levels.size():
		level_settings = levels[current_level]

func setupTimers():
	flipTimer.timeout.connect(turnOverCards)
	flipTimer.one_shot = true
	add_child(flipTimer)

	matchTimer.timeout.connect(matchCardsAndScore)
	matchTimer.one_shot = true
	add_child(matchTimer)

func chooseCard(c):
	if card1 == null:
		card1 = c
		card1.flip()
		card1.set_disabled(true)
	elif card2 == null:
		card2 = c
		card2.flip()
		card2.set_disabled(true)
		#moves += 1
		#movesLabel.text = str(moves)
		checkCards()

func checkCards():
	if card1.word == card2.word:
		matchTimer.start(0.3)
	else:
		flipTimer.start(1)

func turnOverCards():
	card1.flip()
	card2.flip()
	card1.set_disabled(false)
	card2.set_disabled(false)
	card1 = null
	card2 = null

func matchCardsAndScore():
	if card1.click_count <= 3 and card2.click_count <= 3:
		Game.score += 2
	else:
		Game.score += 1
	Game.scoreLabel.text = str(Game.score)
	
	card1.set_modulate(Color(0.5,0.5,0.5,0.5))
	card2.set_modulate(Color(0.5,0.5,0.5,0.5))
	card1 = null
	card2 = null

	pairs_found += 1
	if pairs_found == level_settings["pairs"]:
		Game.addSecondsAnimation()
		current_level += 1
		matchLevel()
		Game.generateLevel()
