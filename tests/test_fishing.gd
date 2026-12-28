extends SceneTree
## godot --headless --path . -s tests/test_fishing.gd

const C := preload("res://scripts/systems/fishing_controller.gd")

func _initialize() -> void:
	var falhas := 0
	for f in 3:
		var n := 0
		for i in 200:
			if _pescar(f, i, "bom") == C.State.CAUGHT:
				n += 1
		print("peixe %d: %d/200 capturas jogando bem" % [f, n])
		if n == 0:
			falhas += 1
	if _pescar(2, 1, "sempre") != C.State.ESCAPED:
		falhas += 1
	if _pescar(1, 1, "nunca") != C.State.ESCAPED:
		falhas += 1
	print("OK" if falhas == 0 else "FALHOU: %d" % falhas)
	quit(falhas)

func _pescar(indice: int, semente: int, estilo: String) -> int:
	var c := C.new()
	c.rng.seed = semente
	c.fish_list = [c.fish_list[indice]]
	c.press()
	c.release()
	var passos := 0
	while c.state != C.State.CAUGHT and c.state != C.State.ESCAPED and passos < 20000:
		passos += 1
		if c.state == C.State.BITE:
			c.press()
		if c.state == C.State.REELING:
			match estilo:
				"bom": c.segurando = c.tensao < (0.45 if c.arrancando else 0.8)
				"sempre": c.segurando = true
				"nunca": c.segurando = false
		c.update(1.0 / 60.0)
	var fim: int = c.state
	c.free()
	return fim
