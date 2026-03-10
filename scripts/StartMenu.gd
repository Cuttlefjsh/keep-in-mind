extends Control

@onready var Game = get_tree().current_scene

var randomNum = randi_range(0, 8)
var matchTimer = Timer.new()
var delay = 1.4

var button1
var button2
var button1_clicked = false
var button2_clicked = false
var buttonBack = load('res://art/IN.png')
var buttonHover = load('res://art/IN_hovered.png')
var button1pressed = load("res://Art/"+str(randomNum)+"-"+str(1)+".png")
var button2pressed = load("res://Art/"+str(randomNum)+"-"+str(2)+".png")

func _ready():
	#await get_tree().process_frame
	definePair()

func definePair():
	$button1.texture_normal = buttonBack
	$button2.texture_normal = buttonBack
	$button1.texture_hover = buttonHover
	$button2.texture_hover = buttonHover
	$button1.texture_pressed = button1pressed
	$button2.texture_pressed = button2pressed
	$button1.texture_disabled = button1pressed
	$button2.texture_disabled = button2pressed

func _on_button_1_pressed():
	button1_clicked = true
	$button1.disabled = true
	check_conditions()

func _on_button_2_pressed():
	button2_clicked = true
	$button2.disabled = true
	check_conditions()

func check_conditions():
	if button1_clicked and button2_clicked:
		var tween = create_tween()
		tween.tween_property(self, "modulate:a", 0.0, delay)
		await get_tree().create_timer(delay).timeout
		queue_free()
		Game.gameTimer.start()
