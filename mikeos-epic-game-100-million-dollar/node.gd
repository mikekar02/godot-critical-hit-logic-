extends Node

@export var health : int
@export var hitpoints : int
@export var percent : int
var chance :int 

func _ready():
	$Label.modulate = Color.GREEN

func strike(event):
	if health > 0:
		$Label.text = str (health)
		if event.is_action_pressed("hit"):
			chance = randi_range(0,100)
			$Label.modulate = Color.RED
			$Label.text = "ouch!"
			if percent >= chance:
				$Label.text = "Critical Strike!!!"
				health = 0 
			else:
				health = health - hitpoints
		if event.is_action_released("hit"):
			if health >= 50:
				$Label.modulate = Color.GREEN
			elif health >= 25:
				$Label.modulate = Color.YELLOW
			else:
				$Label.modulate = Color.ORANGE_RED
	else:
		$Label.text = "DEAD!!!!"
		$Label.modulate = Color.BLACK

func _input(event: InputEvent) -> void:
	strike(event)
