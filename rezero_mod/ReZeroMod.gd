extends Node
# Re:Zero "Return by Death" mod for Buckshot Roulette.
# Loaded as an autoload via override.cfg next to the game exe.

const VOLUME_DB := 0.0  # громкость: 0 = как есть, -6 тише, +6 громче
# Через сколько секунд после появления чёрного экрана играть звук.
# Больше = позже, меньше = раньше (экран возвращается примерно через 1.25 c).
const DELAY_AFTER_BLACK := 0.5

var player : AudioStreamPlayer
var armed := false

func _init():
	var dir : String = get_script().resource_path.get_base_dir()
	# Подменяем DeathManager.gd нашим наследником (так делает Godot Mod Loader)
	var parent_path := "res://scripts/DeathManager.gd"
	load(parent_path)
	var child : Script = load(dir.path_join("DeathManagerRZ.gd"))
	child.take_over_path(parent_path)

	var mp3 := AudioStreamMP3.new()
	mp3.data = FileAccess.get_file_as_bytes(dir.path_join("return_by_death.mp3"))
	player = AudioStreamPlayer.new()
	player.stream = mp3
	player.bus = "Master"
	player.volume_db = VOLUME_DB
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	print("[ReZeroMod] loaded from ", dir)

func _ready():
	add_child(player)

# Смерть игрока: звук "заряжен"
func arm():
	armed = true

# Чёрный экран появился
func fire_if_armed():
	if (!armed): return
	armed = false
	if (DELAY_AFTER_BLACK > 0.0):
		await get_tree().create_timer(DELAY_AFTER_BLACK).timeout
	player.play()
