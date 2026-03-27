extends Node2D

var hp := 70.0
var orbit_speed := 8.0
var heal_per_second := 3.5
var attack_cooldown := 0.0

func orbit_and_support(hero_pos: Vector2, enemies: Array[Node2D], delta: float) -> void:
	var offset := (position - hero_pos).normalized() * 36.0
	if offset == Vector2.ZERO:
		offset = Vector2.RIGHT * 36.0
	var desired := hero_pos + offset.rotated(delta * orbit_speed)
	position = position.lerp(desired, 0.1)

	attack_cooldown = max(0.0, attack_cooldown - delta)
	if attack_cooldown <= 0.0:
		var target := _closest_enemy(enemies)
		if target and position.distance_to(target.position) < 180.0:
			target.call("take_damage", 10.0)
			attack_cooldown = 0.5

func _closest_enemy(enemies: Array[Node2D]) -> Node2D:
	var closest: Node2D
	var min_d := INF
	for enemy in enemies:
		if not is_instance_valid(enemy):
			continue
		var d := position.distance_to(enemy.position)
		if d < min_d:
			min_d = d
			closest = enemy
	return closest

func heal_tick(delta: float) -> float:
	return heal_per_second * delta

func take_damage(value: float) -> void:
	hp -= value

func is_dead() -> bool:
	return hp <= 0.0
