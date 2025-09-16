extends CanvasLayer

const HEART_ROW_SIZE = 8
const HEART_OFFSET = 16
@onready var timer = $"../Timer"

func _ready():
	for i in player_data.health: 
		var new_Heart = Sprite2D.new()
		new_Heart.texture = $Heart.texture
		new_Heart.hframes = $Heart.hframes
		$Heart.add_child(new_Heart)

func _process(delta):
	$Ammo_amount.text = var_to_str(player_data.Ammo)
	$timer_countdown.text = var_to_str(timer.time_left).pad_decimals(0)
	
	for Heart in $Heart.get_children():
		var index = Heart.get_index()
		var x = (index % HEART_ROW_SIZE) * HEART_OFFSET
		var y = (index / HEART_ROW_SIZE) * HEART_OFFSET
		Heart.position = Vector2(x,y)
		
		var last_Heart = floor(player_data.health)
		if index > last_Heart:
			Heart.frame = 0
		if index == last_Heart:
			Heart.frame = (player_data.health - last_Heart) * 4
		if index < last_Heart:
			Heart.frame = 4
