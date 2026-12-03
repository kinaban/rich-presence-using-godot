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

class_name PresenceConfig

extends RefCounted

signal changed

## Just something unique to differentiate presence from one another.
var section := "1"

var app_id: String:
	set(new_app_id):
		if new_app_id == app_id : return
		
		app_id = new_app_id
		changed.emit()

var app_name: String:
	set(new_app_name):
		if new_app_name == app_name : return
		
		app_name = new_app_name
		changed.emit()

var process_path: String:
	set(new_process_path):
		if new_process_path == process_path : return
		
		process_path = new_process_path
		changed.emit()

var details: String:
	set(new_details):
		if new_details == details : return
		
		details = new_details
		changed.emit()

var state: String:
	set(new_state):
		if state == new_state : return
		
		state = new_state
		changed.emit()

var assets_large_image: String:
	set(new_assets_large_image):
		if new_assets_large_image == assets_large_image : return
		
		assets_large_image = new_assets_large_image
		changed.emit()

var assets_small_image: String:
	set(new_assets_small_image):
		if new_assets_small_image == assets_small_image : return
		
		assets_small_image = new_assets_small_image
		changed.emit()

var is_enabled: bool:
	set(new_enabled):
		if new_enabled == is_enabled : return
		
		is_enabled = new_enabled
		changed.emit()
