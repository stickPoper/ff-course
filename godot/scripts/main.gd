extends Node2D

const ENEMY_SCENE := preload("res://scenes/enemy.tscn")
const MERC_SCENE := preload("res://scenes/mercenary.tscn")

@export var enemy_spawn_interval: float = 1.5
@export var max_enemies: int = 14

var hero_hp := 100.0
var hero_max_hp := 100.0
var hero_speed := 280.0
var hero_position := Vector2(200, 240)
var hero_damage := 20.0
var recruited := 0
var score := 0
var boss_spawned := false
var game_over := false
var victory := false

var enemies: Array[Node2D] = []
var mercs: Array[Node2D] = []
var spawn_timer := 0.0

var guild_pos := Vector2(180, 560)
var guild_radius := 48.0

func _ready() -> void:
	set_process(true)
	set_physics_process(true)

func _physics_process(delta: float) -> void:
	if game_over or victory:
		queue_redraw()
		return

	_update_hero(delta)
	_update_spawn(delta)
	_update_recruit()
	_update_combat(delta)
	_update_end_state()
	queue_redraw()

func _update_hero(delta: float) -> void:
	var input_vec := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	hero_position += input_vec * hero_speed * delta
	hero_position.x = clamp(hero_position.x, 20.0, 1240.0)
	hero_position.y = clamp(hero_position.y, 20.0, 700.0)

func _update_spawn(delta: float) -> void:
	spawn_timer += delta
	if spawn_timer >= enemy_spawn_interval and enemies.size() < max_enemies:
		spawn_timer = 0.0
		_spawn_enemy()

	if not boss_spawned and score >= 80 and recruited >= 2:
		boss_spawned = true
		_spawn_enemy(true)

func _spawn_enemy(is_boss: bool = false) -> void:
	var enemy: Node2D = ENEMY_SCENE.instantiate()
	enemy.position = Vector2(randi_range(30, 1240), randi_range(30, 700))
	enemy.call("setup", is_boss)
	add_child(enemy)
	enemies.append(enemy)

func _update_recruit() -> void:
	if Input.is_action_just_pressed("recruit") and recruited < 2:
		if hero_position.distance_to(guild_pos) <= guild_radius + 24.0:
			var merc: Node2D = MERC_SCENE.instantiate()
			merc.position = hero_position + Vector2(30 * (recruited + 1), 0)
			add_child(merc)
			mercs.append(merc)
			recruited += 1

func _update_combat(delta: float) -> void:
	for merc in mercs:
		merc.call("orbit_and_support", hero_position, enemies, delta)
		if hero_hp < hero_max_hp:
			hero_hp = min(hero_max_hp, hero_hp + merc.call("heal_tick", delta))

	if Input.is_action_just_pressed("attack"):
		var target := _closest_enemy()
		if target:
			target.call("take_damage", hero_damage)

	for enemy in enemies:
		if not is_instance_valid(enemy):
			continue
		enemy.call("chase", hero_position, delta)
		if enemy.position.distance_to(hero_position) < enemy.call("collision_radius") + 12.0:
			hero_hp -= enemy.call("touch_damage") * delta
		for merc in mercs:
			if is_instance_valid(merc) and enemy.position.distance_to(merc.position) < enemy.call("collision_radius") + 10.0:
				merc.call("take_damage", enemy.call("touch_damage") * delta)

	_cleanup_entities()

func _closest_enemy() -> Node2D:
	var closest: Node2D
	var min_d := INF
	for enemy in enemies:
		if not is_instance_valid(enemy):
			continue
		var d := enemy.position.distance_to(hero_position)
		if d < min_d:
			min_d = d
			closest = enemy
	return closest

func _cleanup_entities() -> void:
	var alive_enemies: Array[Node2D] = []
	for e in enemies:
		if not is_instance_valid(e):
			continue
		if e.call("is_dead"):
			if e.call("is_boss"):
				score += 100
				victory = true
			else:
				score += 10
			e.queue_free()
			continue
		alive_enemies.append(e)
	enemies = alive_enemies

	var alive_mercs: Array[Node2D] = []
	for m in mercs:
		if not is_instance_valid(m):
			continue
		if m.call("is_dead"):
			m.queue_free()
			continue
		alive_mercs.append(m)
	mercs = alive_mercs
	recruited = mercs.size()

func _update_end_state() -> void:
	if hero_hp <= 0.0:
		game_over = true

func _draw() -> void:
	draw_circle(guild_pos, guild_radius, Color.YELLOW)
	draw_circle(hero_position, 12.0, Color.LIME_GREEN)

	for merc in mercs:
		if is_instance_valid(merc):
			draw_circle(merc.position, 10.0, Color.CORNFLOWER_BLUE)

	for enemy in enemies:
		if is_instance_valid(enemy):
			draw_circle(enemy.position, enemy.call("collision_radius"), enemy.call("debug_color"))

	draw_string(ThemeDB.fallback_font, Vector2(24, 30), "HP: %d/%d  Mercs: %d/2  Enemies: %d  Score: %d" % [int(hero_hp), int(hero_max_hp), recruited, enemies.size(), score], HORIZONTAL_ALIGNMENT_LEFT, -1, 20)
	draw_string(ThemeDB.fallback_font, Vector2(24, 56), "WASD mover | ESPAÇO atacar | E recrutar na guilda", HORIZONTAL_ALIGNMENT_LEFT, -1, 18)

	if game_over:
		draw_string(ThemeDB.fallback_font, Vector2(480, 360), "VOCE MORREU", HORIZONTAL_ALIGNMENT_LEFT, -1, 36)
	elif victory:
		draw_string(ThemeDB.fallback_font, Vector2(460, 360), "VITORIA", HORIZONTAL_ALIGNMENT_LEFT, -1, 36)
