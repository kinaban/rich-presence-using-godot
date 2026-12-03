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

@tool

extends Label

@export var version_fallback := "0.0.0": ## Used when project settings version is empty
	set(new_version_fallback):
		version_fallback = new_version_fallback
		_update_settings()

@export var prefix := "v": ## The text before the version
	set(new_prefix):
		prefix = new_prefix
		_update_settings()

@export var is_prefix_enabled := true:
	set(new_prefix_enabled):
		is_prefix_enabled = new_prefix_enabled
		_update_settings()


func _ready() -> void:
	_update_settings()
	
	ProjectSettings.settings_changed.connect(_on_settings_changed)


func _get_configuration_warnings() -> PackedStringArray:
	var warning_list := PackedStringArray()
	var version := str(ProjectSettings.get_setting("application/config/version"), "")
	
	if version.is_empty():
		warning_list.append("Project Settings version is empty")
	
	return warning_list


func _update_settings() -> void:
	var version := str(ProjectSettings.get_setting("application/config/version"), "")
	var actual_version := version_fallback if version.is_empty() else version
	var actual_prefix := prefix if is_prefix_enabled else ""
	
	text = "%s%s" % [actual_prefix, actual_version]
	update_configuration_warnings()


func _on_settings_changed() -> void:
	_update_settings()
