# SendToEmacs
SendToEmacs is a small Godot plugin to make the workflow with Emacs as an external editor as smooth as possible. Currently, it simply adds an option in the context menu when you right click a node in the scene editor to send the selected node(s)' "@onready" references to emacs and paste it in the current buffer at point. This is supposed to emulate the functionality of dragging and dropping a node into the script editor in Godot.

I might eventually add other features such as opening a folder with dired, but for now this is all I need.
