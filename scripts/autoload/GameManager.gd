extends Node
## GameManager (Autoload)
##
## Purpose:
##   Owns the global game state, the pause state, and the in-game calendar
##   (current day and time of day).
##
## Responsibilities:
##   - Track the current game state (menu / playing).
##   - Pause and unpause the game.
##   - Advance in-game time and roll over into new days.
##
## Dependencies:
##   None. Other systems listen to this manager's signals.
##
## Signals:
##   game_state_changed(state) - the overall game state changed.
##   pause_toggled(paused)     - the game was paused or resumed.
##   time_changed(hour, minute) - the in-game clock advanced one minute.
##   day_started(day)          - a new day began (also fired for day 1).
##
## Extension points:
##   - Add more GameState values (e.g. CUTSCENE, SLEEPING) as needed.
##   - Seasons/weather can layer on top of day_started later.

signal game_state_changed(state: GameState)
signal pause_toggled(paused: bool)
signal time_changed(hour: int, minute: int)
signal day_started(day: int)

enum GameState {
	MAIN_MENU,
	PLAYING,
}

const DAY_START_HOUR: int = 6
const HOURS_PER_DAY: int = 24
const MINUTES_PER_HOUR: int = 60
## One in-game minute passes per this many real seconds.
const REAL_SECONDS_PER_GAME_MINUTE: float = 1.0

var game_state: GameState = GameState.PLAYING
var is_paused: bool = false
var current_day: int = 1
var current_hour: int = DAY_START_HOUR
var current_minute: int = 0

var _clock_timer: Timer


func _ready() -> void:
	# Keep the manager responsive while the tree is paused so it can unpause.
	process_mode = Node.PROCESS_MODE_ALWAYS
	_create_clock_timer()
	day_started.emit(current_day)


func set_game_state(new_state: GameState) -> void:
	if game_state == new_state:
		return
	game_state = new_state
	# The clock only runs during active gameplay.
	_clock_timer.paused = new_state != GameState.PLAYING
	game_state_changed.emit(game_state)


func set_paused(paused: bool) -> void:
	if is_paused == paused:
		return
	is_paused = paused
	get_tree().paused = paused
	pause_toggled.emit(paused)


func toggle_pause() -> void:
	set_paused(not is_paused)


## Formatted clock for UI/debugging, e.g. "06:30".
func get_time_string() -> String:
	return "%02d:%02d" % [current_hour, current_minute]


func _create_clock_timer() -> void:
	_clock_timer = Timer.new()
	_clock_timer.name = "ClockTimer"
	_clock_timer.wait_time = REAL_SECONDS_PER_GAME_MINUTE
	_clock_timer.one_shot = false
	# The clock must stop while the tree is paused, even though this
	# manager itself keeps processing.
	_clock_timer.process_mode = Node.PROCESS_MODE_PAUSABLE
	_clock_timer.timeout.connect(_on_clock_tick)
	add_child(_clock_timer)
	_clock_timer.start()


func _on_clock_tick() -> void:
	current_minute += 1
	if current_minute >= MINUTES_PER_HOUR:
		current_minute = 0
		current_hour += 1
	if current_hour >= HOURS_PER_DAY:
		_start_new_day()
		return
	time_changed.emit(current_hour, current_minute)


func _start_new_day() -> void:
	current_day += 1
	current_hour = DAY_START_HOUR
	current_minute = 0
	time_changed.emit(current_hour, current_minute)
	day_started.emit(current_day)
