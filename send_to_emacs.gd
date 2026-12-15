@tool
extends EditorPlugin

const EMACS_ICON: Texture2D = preload("res://addons/send_to_emacs/gnuemacs.svg")

var scene_context_menu: SceneEmacsContextMenu
var fs_context_menu: FilesystemEmacsContextMenu

func _enter_tree() -> void:
	scene_context_menu = SceneEmacsContextMenu.new(_on_send_node)
	add_context_menu_plugin(EditorContextMenuPlugin.CONTEXT_SLOT_SCENE_TREE, scene_context_menu)

	fs_context_menu = FilesystemEmacsContextMenu.new(_on_open_in_emacs)
	add_context_menu_plugin(EditorContextMenuPlugin.CONTEXT_SLOT_FILESYSTEM, fs_context_menu)

	print("[SendToEmacs] Loaded successfully.")

func _exit_tree() -> void:
	if scene_context_menu:
		remove_context_menu_plugin(scene_context_menu)
	if fs_context_menu:
		remove_context_menu_plugin(fs_context_menu)

func _on_send_node(nodes: Array) -> void:
	print("[SendToEmacs] Triggered! Nodes count: ", nodes.size())
	if nodes.is_empty():
		return

	var scene_root := EditorInterface.get_edited_scene_root()
	if not scene_root:
		return

	var lines: Array[String] = []
	for node in nodes:
		if not node is Node:
			continue

		var path: String
		if node == scene_root:
			# selecting the scene root itself has relative path "."
			path = "self"
		elif node.unique_name_in_owner:
			path = "%" + str(node.name)
		else:
			path = "$" + str(scene_root.get_path_to(node))

		lines.append("@onready var %s: %s = %s" % [node.name.to_snake_case(), node.get_class(), path])

	var code := "\n".join(lines) + "\n"

	# copy to system clipboard as fallback
	DisplayServer.clipboard_set(code)

	# tell Emacs to insert from the clipboard
	var elisp := "(with-current-buffer (car (buffer-list)) (insert (or (gui-get-selection 'CLIPBOARD) \"\")))"
	var out := []
	var err := OS.execute("emacsclient", ["-e", elisp], out, true)
	print("[SendToEmacs] emacsclient exit=", err, " out=", out)

func _on_open_in_emacs(paths: PackedStringArray) -> void:
	if paths.is_empty():
		return

	var args: PackedStringArray = ["-n", "-r"]
	for res_path in paths:
		args.append(ProjectSettings.globalize_path(res_path))

	var out := []
	var err := OS.execute("emacsclient", args, out, true)
	print("[SendToEmacs] open args=", args, " exit=", err, " out=", out)

class SceneEmacsContextMenu extends EditorContextMenuPlugin:
	var _cb: Callable

	func _init(cb: Callable) -> void:
		_cb = cb

	func _popup_menu(paths: PackedStringArray) -> void:
		if paths.size() > 0:
			add_context_menu_item("Send @onready to Emacs", _cb, EMACS_ICON)

class FilesystemEmacsContextMenu extends EditorContextMenuPlugin:
	var _cb: Callable

	func _init(cb: Callable) -> void:
		_cb = cb

	func _popup_menu(paths: PackedStringArray) -> void:
		if paths.size() > 0:
			add_context_menu_item("Open in Emacs", _cb, EMACS_ICON)
