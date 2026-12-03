"""
Rich Presence Using Godot: A portable Rich Presence application.
Copyright (C) 2026 Kinaban and contributors

This program is free software; you can redistribute it and/or
modify it under the terms of the GNU General Public License
as published by the Free Software Foundation; version 2
of the License.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program; If not, see <http://www.gnu.org/licenses/>.
"""

extends Node

## Window is resized here in order to avoid the delay between resizing and centering.[br]
## For conflicting overrides, the most specific override takes precedence, ex pc < linux.[br]

## Vector2i(0, 0) is considered as ignored.
@export var pc_override: Vector2i


func _enter_tree() -> void:
	if pc_override != Vector2i.ZERO:
		get_window().size = pc_override
	
	## Centers the window
	var window_half_size := DisplayServer.window_get_size() / 2.0
	var screen_half_size := DisplayServer.screen_get_size() / 2.0
	var position := screen_half_size - window_half_size
	
	DisplayServer.window_set_position(position)
	
	## Cleans up, since this no longer serves any purpose.
	queue_free()
