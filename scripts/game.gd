extends  Node

# Maps use '.' for empty. keep every row FLUSH LEFT (no tabs or spaces before it),
# because every character counts as one column.
const LEVELS := [
	"""
...........G
@.o..o.o....
=.=..=.=...=
""",
"""
@.o..o..o..o...
=.=..=..=.....G
...........=...
..............=
""",
"""
...........G
............
............
....o...o..=
..o.=o..=...
@.=..=......
=...........
""",
"""
..o.....
..=.....
.=......
=.o.....
..=....G
.@.=....
.=.....=
""",
]

var index := 0  # which level we're on

func current_map() -> String:
	return LEVELS[index]
	
func restart_level() -> void: # restart the current level
	get_tree().reload_current_scene()
	
func next_level() -> void:
	index = (index + 1) % LEVELS.size() # % wraps back to level 1 after the last one
	get_tree().reload_current_scene()
	
