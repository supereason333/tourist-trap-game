extends SpawnController

signal wave_finished(wave: int)

func spawn_wave(wave: int) -> bool:
	current_wave = wave
	print(wave)
	match wave:
		0:
			await wave_0()
		_:
			return false

	wave_finished.emit()
	return true

func wave_0() -> void:
	spawn(&"enemy", 1, 10, 1)
	await spawn(&"enemy", 0, 10, 1)
