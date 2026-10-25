extends CharacterBody2D

var heathPoints = 10.0
var softAttack = 10.0



var attackPase = false
var inAttackRange = false
var attacker

var mouseInObject = false

var speed = 300
var acceleration = 0.5

var clickPosition = Vector2()
var targetPosition = Vector2()

func _mouse_enter() -> void:
	mouseInObject = true
	
	
func _mouse_exit() -> void:
	mouseInObject = false
	
func _process(delta: float) -> void:
	if mouseInObject == true && Input.is_action_just_pressed("M1") == true:
		GlobalVariable.SelectedObjectID = get_instance_id()
		clickPosition = position
		targetPosition = position 
	
	if heathPoints <= 0:
		queue_free()
	
	if inAttackRange == true && attackPase == true:
		attackPase = false
		attacker.heathPoints -= softAttack
		$Timer.start()

func _physics_process(delta: float) -> void:
	if GlobalVariable.SelectedObjectID == get_instance_id():
		
		if Input.is_action_just_pressed("M2"):
			clickPosition = get_global_mouse_position()
			
		if position.distance_to(clickPosition) > 3:
			targetPosition = (clickPosition - position).normalized()
			velocity = velocity.lerp(targetPosition * speed, acceleration) 
			move_and_slide()
			



func _on_battle_range_body_entered(body: Node2D) -> void:
	if body.get_instance_id() != get_instance_id():
		print("battle started")
		attacker = body
		inAttackRange = true
		$Timer.start()
	else :
		pass


func _on_battle_range_body_exited(body: Node2D) -> void:
	print("battle ended")
	attacker = 0
	inAttackRange = false


func _on_timer_timeout() -> void:
		attackPase = true
