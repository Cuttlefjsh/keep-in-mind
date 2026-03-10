extends Control

var deck = []
var pair_ids = []
var separation = 12
var gameTimer = Timer.new()

var score = 0
var displayedSeconds = 5
var seconds = 5
var scoreLabel
var movesLabel
var secondsLabel


func _ready():
	#await get_tree().process_frame
	setupHud()
	GameManager.Game = self
	generateLevel()
	setupGameTimer()

func setupHud():
	scoreLabel = get_node('HUD/LabelPanelRight/SectionsRight/Favor')
	secondsLabel = get_node('HUD/LabelPanelLeft/SectionsLeft/Seconds')
	scoreLabel.text = str(score)
	secondsLabel.text = str(displayedSeconds)

func setupGameTimer():
	gameTimer.timeout.connect(tick)
	gameTimer.wait_time = 1.0
	gameTimer.one_shot = false
	add_child(gameTimer)
	
func tick():
	if seconds > 0:
		seconds -= 1
		displayedSeconds = seconds 
		updateSecondsLabel(displayedSeconds)
		if seconds <= 5:
			shake_text()
	else:
		seconds = 0
		updateSecondsLabel(0)
		gameTimer.stop()
		gameOver(false)

func addSecondsAnimation():
	var start_value = seconds 
	seconds += GameManager.level_settings["add_seconds"] 
	var tween = create_tween()
	tween.tween_method(updateSecondsLabel, start_value, seconds, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

func updateSecondsLabel(value: int):
	displayedSeconds = value
	secondsLabel.text = str(displayedSeconds)

func generateLevel():
	GameManager.pairs_found = 0
	if GameManager.current_level <= GameManager.levels.size():
		setupGrid()
		fillDeck()
		dealDeck()
	else:
		gameOver(true)

func setupGrid():
	if separation > 1:
		separation -= 2
	$GridContainer.columns = GameManager.level_settings["columns"]
	$GridContainer.add_theme_constant_override("h_separation", separation) 
	$GridContainer.add_theme_constant_override("v_separation", separation)
#	$GridContainer.size = Vector2.ZERO 

func fillDeck():
	deck.clear()
	var all_pairs = range(9) # ЗДЕСЬ ВАЖНО БУДЕТ ИЗМЕНИТЬ ЗНАЧЕНИЕ, ЕСЛИ Я ДОБАВЛЮ ЕЩЁ КАРТ
	all_pairs.shuffle()

	var needed_pairs_count = GameManager.level_settings["pairs"]
	var selected_pairs = all_pairs.slice(0, needed_pairs_count)

	for w in selected_pairs:
		for q in [1, 2]:
			deck.append(Card.new(w, q))

func dealDeck():
	deck.shuffle()
	for child in $GridContainer.get_children():
		$GridContainer.remove_child(child)
		child.free()
	for card in deck:
		$GridContainer.add_child(card)
	await get_tree().process_frame
	$GridContainer.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	
func gameOver(isWin: bool):
	var wonLostLabel = get_node('GameOverScreen/wonLost')
	if isWin:
		wonLostLabel.text = "you've won!"
	#else:
		#wonLostLabel.text = ""
	$GameOverScreen.show()
	get_tree().paused = true
	GameManager.current_level = 1
	GameManager.matchLevel()

func shake_text():
	var tween = create_tween()
	var shake_intensity = randi_range(1, 5) #px
	var shake_time = 0.05
	var original_position = secondsLabel.position

	for i in range(5):
		tween.tween_property(secondsLabel, "position:x", original_position.x + shake_intensity, shake_time)
		tween.tween_property(secondsLabel, "position:x", original_position.x - shake_intensity, shake_time)

	tween.tween_property(secondsLabel, "position:x", original_position.x, shake_time)

func _on_try_again_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()
