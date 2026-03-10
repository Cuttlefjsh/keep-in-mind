extends TextureButton

class_name Card

var cardBack = preload("res://art/back.png")
var cardBackHovered = preload("res://art/back_hovered.png")

var is_flipped: bool = false
var word: int
var quantity: int
var face
var back
var texture_load
var click_count: int = 0

func _ready():
	set_h_size_flags(1)
	set_v_size_flags(1)
	set_ignore_texture_size(true)
	set_stretch_mode(TextureButton.STRETCH_KEEP_ASPECT_CENTERED)

func _init(w, q, s = GameManager.level_settings["side_size"]):
	word = w
	quantity = q
	face = load("res://Art/"+str(w)+"-"+str(q)+".png")
	back = cardBack
	self.texture_normal = back
	self.custom_minimum_size = Vector2(s, s)

func flip():
	click_count += 1
	if is_flipped:
		texture_normal = back
	else:
		texture_normal = face
	is_flipped = !is_flipped

func _pressed():
	GameManager.chooseCard(self)
