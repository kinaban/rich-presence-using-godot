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

extends ConfigResource

const APP_ID_KEY := "app_id"
const APP_NAME_KEY := "app_name"
const PROCESS_PATH_KEY := "process_path"
const DETAILS_KEY := "details"
const STATE_KEY := "state"
const ASSETS_LARGE_IMAGE_KEY := "assets_large_image"
const ASSETS_SMALL_IMAGE_KEY := "assets_small_image"
const ENABLE_KEY := "is_enabled"


func _on_presence_config_change(new_presence_config: PresenceConfig) -> void:
	var section := new_presence_config.section
	
	config_file.set_value(section, APP_ID_KEY, new_presence_config.app_id)
	config_file.set_value(section, APP_NAME_KEY, new_presence_config.app_name)
	config_file.set_value(section, PROCESS_PATH_KEY, new_presence_config.process_path)
	config_file.set_value(section, DETAILS_KEY, new_presence_config.details)
	config_file.set_value(section, STATE_KEY, new_presence_config.state)
	config_file.set_value(section, ASSETS_LARGE_IMAGE_KEY, new_presence_config.assets_large_image)
	config_file.set_value(section, ASSETS_SMALL_IMAGE_KEY, new_presence_config.assets_small_image)
	config_file.set_value(section, ENABLE_KEY, int(new_presence_config.is_enabled))
	
	have_changes = true


func get_presence(section: String) -> PresenceConfig:
	var presence_config := PresenceConfig.new()
	presence_config.section = section
	
	presence_config.app_id = str(config_file.get_value(section, APP_ID_KEY, ""))
	presence_config.app_name = str(config_file.get_value(section, APP_NAME_KEY, ""))
	presence_config.process_path = str(config_file.get_value(section, PROCESS_PATH_KEY, ""))
	presence_config.details = str(config_file.get_value(section, DETAILS_KEY, ""))
	presence_config.state = str(config_file.get_value(section, STATE_KEY, ""))
	presence_config.assets_large_image = str(config_file.get_value(section, ASSETS_LARGE_IMAGE_KEY, ""))
	presence_config.assets_small_image = str(config_file.get_value(section, ASSETS_SMALL_IMAGE_KEY, ""))
	presence_config.is_enabled = Parser.get_bool(config_file.get_value(section, ENABLE_KEY, 0))
	
	presence_config.changed.connect(_on_presence_config_change.bind(presence_config))
	
	return presence_config
