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

extends OptionButton

# Setting this to 0 means there's no height limit.
@export var popup_maximum_height: int


func _ready() -> void:
	resized.connect(_on_resized)
	toggled.connect(_on_toggled)


func _on_resized() -> void:
	var popup := get_popup()
	
	var new_size := Vector2i(int(size.x), popup_maximum_height)
	popup.max_size = new_size
	popup.size = Vector2(new_size.x, popup.size.y)
	
	# We also correct the position because the popup's position on x axis
	# seems to go to 0 when changing its size.
	var new_position := global_position
	new_position.y += get_rect().size.y
	popup.position = new_position


# This is done so that when the window size is very wide
# the popup would still match button width.
func _on_toggled(_is_toggled: bool) -> void:
	_on_resized()
