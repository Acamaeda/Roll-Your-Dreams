extends Node

var main_counter : Counter

func start_ending(mode):
		var results = UI.get_node("ResultScreen")
		var contents = results.get_node("Panel/vbox")
		main_counter = get_parent().get_node("Level Rules").win_counter
		if (!main_counter || mode == Utils.endings.PERFECT): main_counter = get_parent().get_node("Counters/time")
		var rank = choose_rank(mode)
		
		set_up_screen(rank)
		var anim : AnimationPlayer = results.get_node("AnimationPlayer") 
		anim.play("ShowResults")
		await get_tree().create_timer(0.5).timeout
		
		await show_end_dialogue(get_node("Intro Dialogue"))
		contents.visible = true

		await show_end_dialogue(rank.get_node("Rank Dialogue"))
		await show_end_dialogue(get_node("Other Dialogue"))
		await show_end_dialogue(rank.get_node("Final Dialouge"))
		UI.get_node("PauseMenu")._main_menu_btn_pressed()
		results.visible = false

func show_end_dialogue(dialogue : Trigger):
	dialogue.trigger()
	await dialogue.finished

func choose_rank(mode):
	for rank in get_node("Ranks").get_children():
		if (rank.perfect_clear && mode == Utils.endings.PERFECT) || Utils.check_condition(main_counter.value, rank.mode, rank.score_threshold):
			return rank
	return get_node("Ranks").get_child(-1)

func set_up_screen(rank):
		var results = UI.get_node("ResultScreen")
		var contents = results.get_node("Panel/vbox")
		contents.get_node("Main Score/Main Score Text").text = main_counter.display_name + ": " + main_counter.format() + "       Rank: " + rank.rank_name
		
		for counter in get_parent().get_node("Counters").get_children():
			if (!counter.display_name == main_counter.display_name && (counter.display || counter.display_name == "Objects")):
				var stat = load("res://Engine/UI/Level End Stat.tscn").instantiate()
				stat.get_node("Text").text = counter.display_name + ": " + counter.format()
				contents.add_child(stat)
				
		contents.visible = false
		results.visible = true
