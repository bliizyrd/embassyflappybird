extends Node2D

const pipes_scene = preload("res://scenes/pipes.tscn")
#loading the pipes scene so we can make copies of it

var spacing = 600.0
const SPAWN_AHEAD = 1500.0


const GAP_Y_MIN = 205.0
const GAP_X_MAX = 435.0

var next_pipe_x = 900.0
#where the first pair goes
var pipe_list = []
#all pipes that currently exist, oldest first
var score = 0
var game_over = false
var can_restart = false
var high_score = 0
const SAVE_PATH = "user://highscore.save"

@onready var player = $playerscene/player
@onready var borders = $borders
@onready var score_label = $UI/scorelabel
@onready var message_label = $UI/messagelabel

func _ready() -> void:
	player.died.connect(_on_player_died)
	if FileAccess.file_exists(SAVE_PATH):
		high_score = FileAccess.open(SAVE_PATH, FileAccess.READ).get_32()
	update_score_label()
	

func _process(_delta: float) -> void:
	borders.position.x = player.global_position.x
	
	if player.started and not game_over:
		message_label.hide()

	while next_pipe_x < player.global_position.x + SPAWN_AHEAD:
		spawn_pipes(next_pipe_x)
		next_pipe_x += spacing
	#keep creating icicles until we've got enough infront of flappy bird

	if pipe_list.size() > 0 and pipe_list[0].global_position.x < player.global_position.x - 2000.0:
		var old = pipe_list.pop_front()
		old.queue_free()
	
	if can_restart and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()

func spawn_pipes(x: float) -> void:
	var pipes = pipes_scene.instantiate()
	pipes.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_X_MAX))
	#randf picks a random decimal between the given values
	pipes.scored.connect(_on_scored)
	add_child(pipes)
	pipe_list.append(pipes)

func _on_scored() -> void:
	score += 1
	if score > high_score:
		high_score = score
		FileAccess.open(SAVE_PATH, FileAccess.WRITE).store_32(high_score)
	# makes it harder with every point, up to a limit so the player doesnt go insane
	player.speed = min(250.0 + score * 5.0, 450.0)
	spacing = max(600.0 - score * 6.0, 420)
	update_score_label()
	

func update_score_label() -> void:
	score_label.text = "Score: %d\nBest: %d" % [score, high_score]


func _on_player_died() -> void:
	game_over = true
	message_label.text = "Uh Oh, You died!! Press space or tap to try again"
	message_label.show()
	await get_tree().create_timer(1).timeout
	can_restart = true
