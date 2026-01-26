extends Node2D
@export var enemy_scene = PackedScene
@export var total_waves: int = 3
@export var enemies_per_wave: int =5
@export var player: CharacterBody2D


var current_wave: int=0
var enemies_spawned_in_wave: int =0
var enemies_alive: int=0
var screen_size: Vector2

func _ready() -> void:
	screen_size = get_viewport_rect().size
	start_next_wave()

func _process(delta: float) -> void:
	if player:
		player.position.x = clamp(player.position.x, 0, screen_size.x)
		player.position.y = clamp(player.position.y, 0, screen_size.y)


func start_next_wave() -> void:
	current_wave +=1
	if current_wave > total_waves:
		print("Level 1 Complete.")
		#add here the thing that changes the scene to the next level or a message or send player to shop
		return

	enemies_spawned_in_wave = 0
	enemies_alive = 0
	spawn_enemies_for_wave()


func spawn_enemies_for_wave() -> void:
	for i in range(enemies_per_wave):
		var enemy = load("res://path/to/Enemy.tscn") #instead of this, export the enemy scene in the first few lines of code
		add_child(enemy)
		enemy.position = Vector2(randf_range(50,get_viewport_rect().size.x-50), 50 + (current_wave-1) *30)
		enemy.connect("tree_exited", Callable(self, "_on_enemy_died"))
		enemies_alive +=1
		enemies_spawned_in_wave +=1
func _on_enemy_died() -> void:
	enemies_alive -=1
	if enemies_alive <=0 and enemies_spawned_in_wave >= enemies_per_wave:
		start_next_wave()
		
		
