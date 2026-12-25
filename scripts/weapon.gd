extends Node3D

class_name Weapon

var current_ammo = 32

@export var reload_speed:float = 2
@export var attack_time:float = 0.25
@export var speed:float = 20.0
@export var damage:float = 10.0
@export var knockback:float = 5
@export var projectile:PackedScene
@export var viewmodel_root:Node3D

@onready var anim = $"../../stenReload"
@onready var attack_timer: Timer = $"../../Timer"
@onready var current_weapon: Weapon = $"."
@onready var player: CharacterBody3D = $"../.."
@onready var camera: Camera3D = $"../../Camera3D"

# 
func toggle_viewmodel(toggle:bool):
	viewmodel_root.visible = toggle

##func _ready() -> void: self.hide()

func fire_melee() -> void:
	pass

func fire_raycast(origin:Vector3, target:Vector3) -> void:
	pass

func fire_projectile(origin:Vector3, direction:Vector3) -> void:
	if current_ammo == 0:
		attack_timer.start(current_weapon.reload_speed)
		anim.play("stenReload")
		current_ammo = 32
	else:
		var new_projectile :Projectile = projectile.instantiate()
		get_tree().root.add_child(new_projectile)
		new_projectile.add_collision_exception_with(owner)
		new_projectile.damage = damage
		new_projectile.global_position = origin
		new_projectile.velocity = direction * speed
		attack_timer.start(current_weapon.attack_time)
		player.velocity += camera.transform.basis.z * knockback
		current_ammo -= 1
