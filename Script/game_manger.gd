extends Node

@export var PlayerArmy: PackedScene


var spawnArmyPosition = Vector2 (-50,0)
var spawnAmryAmount = 2

func _ready() -> void:
	
	for i in spawnAmryAmount:
		var newArmy = PlayerArmy.instantiate()
		newArmy.heathPoints = RandomNumberGenerator.new().randi_range(10,50)
		print(newArmy.heathPoints )
		newArmy.softAttack = RandomNumberGenerator.new().randi_range(10,50)
		print(newArmy.softAttack)
		add_child(newArmy)
		newArmy.position = spawnArmyPosition
		spawnArmyPosition += Vector2(200,0)
		
		
		

	
