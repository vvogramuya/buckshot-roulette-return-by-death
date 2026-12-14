extends "res://scripts/DeathManager.gd"

func _mod():
	return get_node_or_null("/root/ReZeroMod")

func _ready():
	super()
	viewblocker.visibility_changed.connect(_on_viewblocker_changed)

# Чёрный экран появился -> звук через DELAY_AFTER_BLACK секунд
func _on_viewblocker_changed():
	if (viewblocker.visible):
		var mod = _mod()
		if mod: mod.fire_if_armed()

func Kill(who : String, trueDeath : bool, returningShotgun : bool):
	if (who == "player" and !trueDeath):
		var mod = _mod()
		if mod: mod.arm()
	await super(who, trueDeath, returningShotgun)

func MedicineDeath():
	var mod = _mod()
	if mod: mod.arm()
	await super()
