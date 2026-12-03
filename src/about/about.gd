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

extends PanelContainer


func _on_close_button_pressed() -> void:
	hide()


func _on_godot_description_meta_clicked(meta: Variant) -> void:
	OS.shell_open(meta)


func _on_discord_plugin_description_meta_clicked(meta: Variant) -> void:
	OS.shell_open(meta)


func _on_kenney_game_icons_description_meta_clicked(meta: Variant) -> void:
	OS.shell_open(meta)
