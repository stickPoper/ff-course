extends Node2D

var hp := 35.0
var speed := 110.0
var damage := 8.0
var radius := 11.0
var boss := false

func setup(is_boss: bool) -> void:
	boss = is_boss
	if boss:
		hp = 280.0
		speed = 85.0
		damage = 16.0
		radius = 28.0

func chase(target: Vector2, delta: float) -> void:
	var dir := (target - position).normalized()
	position += dir * speed * delta

func take_damage(value: float) -> void:
	hp -= value

func is_dead() -> bool:
	return hp <= 0.0

func is_boss() -> bool:
	return boss

func collision_radius() -> float:
	return radius

func touch_damage() -> float:
	return damage

func debug_color() -> Color:
	return Color.MEDIUM_PURPLE if boss else Color.INDIAN_RED
