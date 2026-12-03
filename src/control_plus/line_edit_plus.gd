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

extends LineEdit


func _ready() -> void:
	text_submitted.connect(_on_text_submitted)
	focus_entered.connect(_on_focus_entered)


## This sends the focus to the next gui
func _on_text_submitted(_new_text: String) -> void:
	var control := find_next_valid_focus()
	
	if is_instance_valid(control):
		control.grab_focus()

func _on_focus_entered() -> void:
	caret_column = text.length()
