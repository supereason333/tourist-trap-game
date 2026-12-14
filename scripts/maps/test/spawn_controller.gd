extends SpawnController

func spawn_wave(wave: int) -> bool:
	spawning = true
	current_wave = wave
	%WaveLabel.text = "wave: %d" % wave
	wave_started.emit(wave)
	if !has_method(&"wave_%d" % wave):
		return false

	wave_started.emit(wave)
	await call(&"wave_%d" % wave)
	wave_finished.emit(wave)
	spawning = false
	await wait(0.5)
	return true

func wave_0() -> void:
	# spawn(&"enemy", 1, 10, 1)
	spawn(&"normal", 0, 5, 1)
	spawn(&"normal", 1, 5, 1)
	await spawn(&"normal", 2, 10, 1)

func wave_1() -> void:
	# spawn(&"enemy", 1, 10, 1)
	spawn(&"normal", 0, 15, 1)
	spawn(&"normal", 1, 15, 1)
	await spawn(&"normal", 2, 15, 1)

func wave_2() -> void:
	spawn(&"fast", 0, 10, 0.6)
	spawn(&"fast", 1, 10, 0.6)
	await spawn(&"normal", 2, 10, 1)
	await spawn(&"rich", 2, 2, 1)

func wave_3() -> void:
	spawn(&"fast", 0, 5, 2)
	await wait(1)
	spawn(&"rich", 0, 5, 2)
	spawn(&"fast", 1, 10, 0.6)
	await spawn(&"normal", 2, 10, 1)

func wave_4() -> void:
	spawn(&"rich", 0, 10, 0.5)
	spawn(&"rich", 1, 10, 0.5)
	await spawn(&"normal", 2, 10, 1)

func wave_5() -> void:
	spawn(&"rich", 0, 10, 0.5)
	spawn(&"normal", 1, 10, 0.5)
	await spawn(&"rich", 2, 10, 1)

	await wait(5)

	spawn(&"fast", 0, 10, 0.5)
	spawn(&"fast", 1, 10, 0.5)
	await spawn(&"fast", 2, 10, 1)

func wave_6() -> void:
	spawn(&"rich", 0, 10, 1)
	spawn(&"rich", 1, 10, 1)
	await spawn(&"rich", 2, 10, 1)

	await wait(3)

	spawn(&"fast", 0, 10, 0.5)
	spawn(&"fast", 1, 10, 0.5)
	await spawn(&"fast", 2, 10, 0.5)

	await wait(3)

	spawn(&"very_rich", 0, 1, 0.5)
	spawn(&"very_rich", 1, 1, 0.5)
	await spawn(&"very_rich", 2, 10, 0.5)

func wave_7() -> void:
	spawn(&"very_rich", 0, 5, 1)
	spawn(&"very_rich", 1, 5, 1)
	await spawn(&"very_rich", 2, 10, 1)

	await wait(5)

	spawn(&"fast", 0, 20, 0.5)
	spawn(&"fast", 1, 20, 0.5)
	await spawn(&"fast", 2, 20, 0.5)

	await wait(3)

	spawn(&"very_rich", 0, 3, 0.5)
	spawn(&"very_rich", 1, 3, 0.5)
	await spawn(&"very_rich", 2, 3, 0.5)

func wave_8() -> void:
	spawn(&"very_rich", 0, 10, 1)
	spawn(&"very_rich", 1, 10, 1)
	await spawn(&"very_rich", 2, 20, 0.5)

	await wait(5)

	spawn(&"normal", 0, 20, 0.5)
	spawn(&"normal", 1, 20, 0.5)
	await spawn(&"normal", 2, 20, 0.5)

	await wait(3)

	spawn_singular(&"boss_1", 0)
	spawn_singular(&"boss_1", 1)
	spawn_singular(&"boss_1", 2)

func wave_9() -> void:
	spawn(&"very_rich", 0, 10, 1)
	spawn(&"very_rich", 1, 10, 1)
	await spawn(&"very_rich", 2, 20, 0.5)

	await wait(5)

	spawn(&"rich", 0, 20, 0.5)
	spawn(&"rich", 1, 20, 0.5)
	await spawn(&"rich", 2, 20, 0.5)

	await wait(3)

	spawn(&"boss_1", 0, 3, 1.5)
	spawn(&"boss_1", 1, 3, 1.5)
	await spawn(&"boss_1", 2, 6, 0.75)

func wave_10() -> void:
	spawn(&"very_rich", 0, 10, 1)
	spawn(&"boss_1", 1, 10, 1)
	await spawn(&"very_rich", 2, 20, 0.5)

	await wait(5)

	spawn(&"boss_1", 0, 5, 0.5)
	spawn(&"rich", 1, 20, 0.5)
	await spawn(&"rich", 2, 20, 0.5)

	await wait(3)

	spawn(&"boss_1", 0, 3, 1.5)
	spawn(&"boss_1", 1, 3, 1.5)
	spawn(&"boss_1", 2, 6, 0.75)

func wave_11() -> void:
	spawn(&"boss_1", 0, 5, 1)
	spawn(&"boss_1", 1, 5, 1)
	spawn(&"boss_1", 2, 10, 0.5)

	await wait(0.25)

	spawn(&"very_rich", 0, 5, 1)
	spawn(&"very_rich", 1, 5, 1)
	await spawn(&"very_rich", 2, 10, 0.5)

	await wait(5)

	spawn(&"boss_1", 0, 5, 0.5)
	spawn(&"very_rich", 1, 20, 0.5)
	await spawn(&"very_rich", 2, 20, 0.5)

	await wait(3)

	spawn_singular(&"boss_2", 0)
	spawn_singular(&"boss_2", 1)
	spawn_singular(&"boss_2", 2)

func wave_12() -> void:
	spawn(&"boss_1", 0, 2, 1)
	spawn(&"boss_1", 1, 2, 1)
	spawn(&"boss_1", 2, 2, 1)

	await wait(1.5)

	spawn_singular(&"boss_2", 0)
	spawn_singular(&"boss_2", 1)
	spawn_singular(&"boss_2", 2)

	await wait(2)

	spawn_singular(&"boss_2", 0)
	spawn_singular(&"boss_2", 1)
	spawn_singular(&"boss_2", 2)

	spawn(&"very_rich", 0, 20, 1)
	spawn(&"very_rich", 1, 20, 1)
	await spawn(&"very_rich", 2, 20, 0.5)

func wave_13() -> void:
	spawn(&"boss_1", 0, 2, 1)
	spawn(&"boss_1", 1, 2, 1)
	spawn(&"boss_1", 2, 2, 1)

	await wait(1.5)

	spawn_singular(&"boss_2", 0)
	spawn_singular(&"boss_2", 1)
	spawn_singular(&"boss_2", 2)

	await wait(10)

	spawn_singular(&"boss_fast", 0)
	spawn_singular(&"boss_fast", 1)
	spawn_singular(&"boss_fast", 2)

	await wait(5)

	spawn_singular(&"boss_fast", 0)
	spawn_singular(&"boss_fast", 1)
	spawn_singular(&"boss_fast", 2)

func wave_14() -> void:
	spawn(&"elon_musk", 0, 10, 1)
	spawn(&"elon_musk", 1, 10, 1)
	spawn(&"elon_musk", 2, 10, 1)
