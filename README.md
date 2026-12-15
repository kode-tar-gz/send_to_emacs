# SendToEmacs
SendToEmacs is a small Godot plugin that aims to make the workflow of Godot + Emacs as smooth and seamless as possible. Currently, it only gives you some simple commands to interact with Emacs from within godot:
- Send the selected node(s)'s `@onready` references to Emacs and paste it in the current buffer at point. This is supposed to emulate the functionality of dragging and dropping a node into the script editor in Godot.
- Right click to open file / directory within Emacs.

I'm relatively new to Godot, so I haven't encountered that many different use cases yet, thus the lack of features. However, as I keep working with the engine and my experience in it grows, I'll keep expanding this plugin with features until I feel like the workflow is unified. So feel free to make feature requests / suggestions!

## Installation
The installation is very simple. You can just clone this repo directly into your Project's `res://addons/` directory; SendToEmacs expects to be in that directory. Then, in *"Project -> Project Settings -> Plugins"*, enable SendToEmacs.

For a *(much)* better integration, there's a lot you can do before even installing this plugin:
- installing the `gdscript-mode` package:
```elisp
;; with use-package:
(use-package gdscript-mode
  :hook (gdscript-mode . eglot-ensure)) ;; Optional but highly recommended
```
- setting emacs as your external editor:
  In *"Editor -> Editor Settings -> Text Editor -> External"*, set *"Exec Path"* to `emacsclient`, *"Exec Flags"* to `-n -r -a "emacs" {file}`, and check *"Use External Editor"*. Make sure you have the emacs daemon / server running before using this. You can do so either through activating it as a service with your init system, or if you use `startx` like me, simply adding `emacs --daemon` in your `.xinitrc` does the trick as well.



**DISCLAIMER:** This plugin is made with some AI assistance.

SVG icons taken from [simple-icons](https://github.com/simple-icons/simple-icons).
