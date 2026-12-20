#extends CharacterBody3D
#
#
#signal GRACE_CHECK
#signal GRACE_EX
#
#func _physics_process(_delta: float) -> void:
#	# Add the gravity.
#	if not is_on_floor():
#		emit_signal("GRACE_CHECK")
#	else:
#		emit_signal("GRACE_EX")
#
#	move_and_slide()
