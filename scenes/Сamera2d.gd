extends Camera2D

#насколько сильно камера тянется к мыши (больше - сильнее)
@export var lean_amount: float = 0.01
#скорость сглаживания (выше - резче)
@export var follow_speed: float = 10.0 

func _process(delta):
	#pass
	#получаем позицию мыши относительно центра экрана
	var mouse_pos = get_viewport().get_mouse_position()
	var screen_size = get_viewport().get_visible_rect().size
	#вычисляем направление от центра экрана (от -0.5 до 0.5)
	var direction = (mouse_pos / screen_size) - Vector2(0.5, 0.5)
	#рассчитываем смещение
	var target_offset = direction * screen_size * lean_amount
	#плавно двигаем камеру к курсору (lerp)
	offset = offset.lerp(target_offset, follow_speed * delta)
