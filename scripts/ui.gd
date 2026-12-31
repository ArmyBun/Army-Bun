extends CanvasLayer

@onready var jump_label: Label = $JumpPowerLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$JumpPowerLabel.text = str(0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_player_jump_hold_changed(new_jump: Variant) -> void:
	jump_label.text = str(new_jump)
