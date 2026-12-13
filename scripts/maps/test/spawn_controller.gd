extends SpawnController

func spawn_wave(wave: int) -> bool:
	current_wave = wave
	%WaveLabel.text = "wave: %d" % wave
	wave_started.emit(wave)
	if !has_method(&"wave_%d" % wave):
		return false

	wave_started.emit(wave)
	await call(&"wave_%d" % wave)
	wave_finished.emit(wave)
	return true

func wave_0() -> void:
	# spawn(&"enemy", 1, 10, 1)
	spawn(&"enemy", 0, 2, 1)
	spawn(&"enemy", 1, 1, 1)
	spawn(&"enemy", 2, 1, 1)
	await spawn(&"enemy", 3, 2, 1)

func wave_1() -> void:
	# spawn(&"enemy", 1, 10, 1)
	spawn(&"fast_enemy", 1, 3, 1)
	await spawn(&"fast_enemy", 0, 5, 1)

func wave_2() -> void:
	# spawn(&"enemy", 1, 10, 1)
	await spawn(&"fast_enemy", 0, 1, 1)
