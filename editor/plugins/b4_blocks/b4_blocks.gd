
@tool
extends EditorPlugin

var panel: VBoxContainer

func _enter_tree():
	panel = VBoxContainer.new()
	panel.name = "B4 Blocks"

	var title = Label.new()
	title.text = "B4 BLOCKS"
	panel.add_child(title)

	var subtitle = Label.new()
	subtitle.text = "Visual Programming"
	panel.add_child(subtitle)

	for block_name in [
		"Motion: Move 10",
		"Motion: Turn 15",
		"Control: Repeat 10",
		"Control: If",
		"Variables: Create Variable",
		"Sound: Play Sound"
	]:
		var block = Button.new()
		block.text = block_name
		panel.add_child(block)

	add_control_to_dock(DOCK_SLOT_LEFT_UL, panel)

func _exit_tree():
	if panel:
		remove_control_from_docks(panel)
		panel.queue_free()
