extends Node2D

class_name Game
const GEM = preload("res://scenes/gem/gem.tscn")
const EXPLODE = preload("res://assets/explode.wav")

const MARGIN: float = 70.0

@onready var spawn_timer: Timer = $SpawnTimer
@onready var paddle: Paddle = $Paddle
@onready var score_sound: AudioStreamPlayer2D = $ScoreSound
@onready var sound: AudioStreamPlayer = $Sound
@onready var score_label: Label = $ScoreLabel



var _score: int = 0

static var _vp_r: Rect2

static func get_vpr() -> Rect2:
	return _vp_r

var score_mutex = Mutex.new()

func increment():
	score_mutex.lock()
	_score += 1
	score_mutex.unlock()
	return _score

func update_vp() -> void:
	_vp_r = get_viewport_rect()
	pass

func _ready() -> void:
	update_vp()
	get_viewport().size_changed.connect(update_vp)
	spawn_gem()

func _init() -> void:
	print("game::init")

func _enter_tree() -> void:
	print("game::enter")
	
func spawn_gem() -> void:
	var new_gem: Gem = GEM.instantiate()
	var x_pos: float = randf_range(
		_vp_r.position.x + MARGIN, 
		_vp_r.end.x - MARGIN
	)
	new_gem.position = Vector2(x_pos, -MARGIN)
	new_gem.gem_off_screen.connect(_on_gem_off_screen)
	add_child(new_gem)


func stop_all() -> void:
	sound.stop()
	sound.stream = EXPLODE
	sound.play()
	spawn_timer.stop()
	paddle.set_process(false)
	for c in get_children():
		if c is Gem:
			c.set_process(false)

func _on_paddle_area_entered(area: Area2D) -> void:
	print("gem catched ", area)
	var score = increment()
	score_label.text = "%03d" % score 
	if score_sound.playing == false:
		score_sound.position = area.position
		score_sound.play()



func _on_gem_off_screen() -> void:
	stop_all()
	print("Game over")
 

func _on_timer_timeout() -> void:
	spawn_gem()
