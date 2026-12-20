extends CharacterBody3D

class_name Projectile

var damage:float

func _physics_process(delta: float) -> void:
	#
	var collision = move_and_collide(velocity * delta)
	if collision:
		## Hit logic goes here
		queue_free()
