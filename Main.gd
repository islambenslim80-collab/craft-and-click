extends Node2D

const WORLD_SIZE := Vector2(800, 480)
const PLAYER_SPEED := 220.0
const SPELL_SPEED := 430.0

var player := Vector2(70, 240)
var health := 5
var crystal_count := 0
var spell_cooldown := 0.0
var gate_open := false
var game_over := false
var puzzle_visible := false
var held_directions: Dictionary = {}

var crystals: Array[Dictionary] = [
	{"pos": Vector2(210, 105), "collected": false},
	{"pos": Vector2(385, 350), "collected": false},
	{"pos": Vector2(565, 120), "collected": false}
]
var enemies: Array[Dictionary] = [
	{"pos": Vector2(315, 210), "hp": 2, "direction": 1.0},
	{"pos": Vector2(500, 300), "hp": 2, "direction": -1.0},
	{"pos": Vector2(650, 220), "hp": 3, "direction": 1.0}
]
var spells: Array[Dictionary] = []

var status_label: Label
var puzzle_panel: PanelContainer
var answer_input: LineEdit


func _ready() -> void:
	_build_ui()
	_set_status("اجمع البلورات، اهزم الحراس، ثم حلّ لغز البوابة.")
	queue_redraw()


func _build_ui() -> void:
	var ui := CanvasLayer.new()
	add_child(ui)

	var screen := Control.new()
	screen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	screen.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.add_child(screen)

	status_label = Label.new()
	status_label.position = Vector2(12, 8)
	status_label.size = Vector2(776, 62)
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status_label.add_theme_font_size_override("font_size", 18)
	screen.add_child(status_label)

	var spell_button := Button.new()
	spell_button.text = "أطلق تعويذة ✨"
	spell_button.position = Vector2(12, 398)
	spell_button.size = Vector2(170, 54)
	spell_button.pressed.connect(_cast_spell)
	screen.add_child(spell_button)

	var pad := GridContainer.new()
	pad.columns = 3
	pad.position = Vector2(640, 366)
	pad.size = Vector2(148, 104)
	screen.add_child(pad)

	_add_pad_cell(pad)
	_add_direction_button(pad, "ui_up", "▲")
	_add_pad_cell(pad)
	_add_direction_button(pad, "ui_left", "◀")
	_add_direction_button(pad, "ui_down", "▼")
	_add_direction_button(pad, "ui_right", "▶")

	puzzle_panel = PanelContainer.new()
	puzzle_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	puzzle_panel.position = Vector2(-175, -100)
	puzzle_panel.size = Vector2(350, 200)
	puzzle_panel.visible = false
	screen.add_child(puzzle_panel)

	var layout := VBoxContainer.new()
	puzzle_panel.add_child(layout)

	var question := Label.new()
	question.text = "لغز البوابة\nأنا أضيء الظلام، وأمنح القمر نوره. ما أنا؟"
	question.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	question.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(question)

	answer_input = LineEdit.new()
	answer_input.placeholder_text = "اكتب الإجابة"
	answer_input.text_submitted.connect(_submit_answer_text)
	layout.add_child(answer_input)

	var submit := Button.new()
	submit.text = "إجابة"
	submit.pressed.connect(_submit_answer)
	layout.add_child(submit)


func _add_pad_cell(pad: GridContainer) -> void:
	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(46, 34)
	pad.add_child(spacer)


func _add_direction_button(pad: GridContainer, action: String, text: String) -> void:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(46, 34)
	button.button_down.connect(func() -> void: held_directions[action] = true)
	button.button_up.connect(func() -> void: held_directions.erase(action))
	pad.add_child(button)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SPACE:
			_cast_spell()
		elif event.keycode == KEY_ENTER and puzzle_visible:
			_submit_answer()
		elif event.keycode == KEY_R and game_over:
			get_tree().reload_current_scene()


func _process(delta: float) -> void:
	if game_over or puzzle_visible:
		return

	var direction := Vector2(
		float(Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT)) \
			- float(Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT)),
		float(Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)) \
			- float(Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP))
	)
	direction += Vector2(
		float(held_directions.has("ui_right")) - float(held_directions.has("ui_left")),
		float(held_directions.has("ui_down")) - float(held_directions.has("ui_up"))
	)
	direction = direction.limit_length(1.0)
	player += direction * PLAYER_SPEED * delta
	player.x = clampf(player.x, 15.0, 785.0)
	player.y = clampf(player.y, 15.0, 465.0)
	spell_cooldown = maxf(0.0, spell_cooldown - delta)

	_update_crystals()
	_update_enemies(delta)
	_update_spells(delta)
	_check_gate()
	queue_redraw()


func _update_crystals() -> void:
	for crystal in crystals:
		if not crystal["collected"] and player.distance_to(crystal["pos"]) < 25.0:
			crystal["collected"] = true
			crystal_count += 1
			_set_status("وجدت بلورة سحرية! (%d/3)" % crystal_count)


func _update_enemies(delta: float) -> void:
	for enemy in enemies:
		if enemy["hp"] <= 0:
			continue

		var pos: Vector2 = enemy["pos"]
		var direction: float = enemy["direction"]
		pos.x += direction * 85.0 * delta

		if pos.x < 280.0 or pos.x > 720.0:
			direction *= -1.0

		enemy["pos"] = pos
		enemy["direction"] = direction

		if player.distance_to(pos) < 27.0:
			health -= 1
			player = Vector2(70, 240)
			if health <= 0:
				game_over = true
				_set_status("انتهت المغامرة! اضغط R لإعادة المحاولة.")
			else:
				_set_status("أصابك حارس! الصحة: %d" % health)


func _cast_spell() -> void:
	if game_over or puzzle_visible or spell_cooldown > 0.0:
		return

	var target_index := -1
	var nearest_distance := INF
	for i in range(enemies.size()):
		if enemies[i]["hp"] <= 0:
			continue
		var distance: float = player.distance_to(enemies[i]["pos"])
		if distance < nearest_distance:
			nearest_distance = distance
			target_index = i

	if target_index == -1:
		_set_status("لا يوجد حراس متبقون.")
		return

	var target: Vector2 = enemies[target_index]["pos"]
	var velocity := (target - player).normalized() * SPELL_SPEED
	spells.append({"pos": player, "velocity": velocity})
	spell_cooldown = 0.35


func _update_spells(delta: float) -> void:
	for i in range(spells.size() - 1, -1, -1):
		var spell: Dictionary = spells[i]
		spell["pos"] += spell["velocity"] * delta
		var remove_spell := false

		if spell["pos"].x < 0 or spell["pos"].x > WORLD_SIZE.x \
		or spell["pos"].y < 0 or spell["pos"].y > WORLD_SIZE.y:
			remove_spell = true

		for enemy in enemies:
			if enemy["hp"] > 0 and spell["pos"].distance_to(enemy["pos"]) < 23.0:
				enemy["hp"] -= 1
				remove_spell = true
				if enemy["hp"] <= 0:
					_set_status("هُزم حارس! تابع طريقك.")
				break

		if remove_spell:
			spells.remove_at(i)
		else:
			spells[i] = spell


func _check_gate() -> void:
	if player.x < 748 or player.y < 180 or player.y > 300:
		return

	if crystal_count < 3:
		_set_status("تحتاج البوابة إلى ثلاث بلورات.")
		player.x = 735
		return

	for enemy in enemies:
		if enemy["hp"] > 0:
			_set_status("اهزم الحراس أولًا.")
			player.x = 735
			return

	if not gate_open:
		puzzle_visible = true
		puzzle_panel.visible = true
		answer_input.grab_focus()
	else:
		game_over = true
		_set_status("فزت! أنقذت مملكة النور ✨")


func _submit_answer_text(_text: String) -> void:
	_submit_answer()


func _submit_answer() -> void:
	var answer := answer_input.text.strip_edges()
	if answer in ["القمر", "النور", "الضوء"]:
		gate_open = true
		puzzle_visible = false
		puzzle_panel.visible = false
		_set_status("أُجيبت الأحجية! ادخل البوابة للفوز.")
	else:
		_set_status("إجابة غير صحيحة؛ حاول التفكير مجددًا.")


func _set_status(text: String) -> void:
	if status_label:
		status_label.text = "الصحة: %d | البلورات: %d/3\n%s" % [
			health, crystal_count, text
		]


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, WORLD_SIZE), Color("#21334a"))
	draw_rect(Rect2(0, 190, 800, 100), Color("#30485a"))

	draw_rect(
		Rect2(760, 190, 30, 100),
		Color("#ffe18a") if gate_open else Color("#7b416d")
	)
	draw_string(
		ThemeDB.default_font, Vector2(735, 175),
		"مفتوحة" if gate_open else "بوابة",
		HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE
	)

	for crystal in crystals:
		if not crystal["collected"]:
			var p: Vector2 = crystal["pos"]
			var points := PackedVector2Array([
				p + Vector2(0, -13), p + Vector2(10, 0),
				p + Vector2(0, 13), p + Vector2(-10, 0)
			])
			draw_colored_polygon(points, Color("#65eaff"))

	for enemy in enemies:
		if enemy["hp"] > 0:
			draw_circle(enemy["pos"], 17, Color("#d84e58"))
			draw_string(
				ThemeDB.default_font, enemy["pos"] + Vector2(-10, -24),
				"♥".repeat(enemy["hp"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 16,
				Color.WHITE
			)

	for spell in spells:
		draw_circle(spell["pos"], 7, Color("#f8d66d"))
	draw_circle(player, 14, Color("#80d8ff"))
	draw_string(
		ThemeDB.default_font, player + Vector2(-17, -21), "البطل",
		HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color.WHITE
	)
