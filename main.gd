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

const DEFAULT_APP_ID := "1561749949119467671"

## Don't make this a constant, godot seems to prevent touching resources marked as const.
var profile_config_resource := preload("uid://dhg8yctepbdw1")

var discord_presence : DiscordRichPresence
var presence_config := profile_config_resource.get_presence("1")

var pid_path_table: Dictionary[String, String]
var path_pid_list_table: Dictionary[String, PackedStringArray]
var path_option_id_table: Dictionary[String, int]

var _selected_process_item: int = -1## The item ID in the process option
var _is_selected_running := false
var _start_time: int

@onready var app_id_edit: LineEdit = %AppIdEdit
@onready var app_name_edit: LineEdit = %AppNameEdit
@onready var process_option: OptionButton = %ProcessOption
@onready var details_edit: LineEdit = %DetailsEdit
@onready var state_edit: LineEdit = %StateEdit
@onready var large_image_edit: LineEdit = %LargeImageEdit
@onready var small_image_edit: LineEdit = %SmallImageEdit
@onready var enable_button: CheckButton = %EnableButton

@onready var about: PanelContainer = %About


func _ready() -> void:
	app_id_edit.text = presence_config.app_id
	app_name_edit.text = presence_config.app_name
	
	var process_path := presence_config.process_path
	if process_path.is_empty() == false:
		var is_running := _is_path_running(process_path)
		var index := _add_item(process_path, is_running)
		process_option.select(index)
		
		# This prevents duplication on process_option when saved path matches a running application.
		path_pid_list_table[process_path] = PackedStringArray()
		prints("Set process option index to", index, process_path)
	
	details_edit.text = presence_config.details
	state_edit.text = presence_config.state
	large_image_edit.text = presence_config.assets_large_image
	small_image_edit.text = presence_config.assets_small_image
	
	# This will only emit signal if true, because the default is already false
	enable_button.set_pressed(presence_config.is_enabled)
	presence_config.changed.connect(_on_presence_config_changed)
	
	refresh()


func _on_presence_config_changed() -> void:
	update_activity()


func refresh() -> void:
	var start := Time.get_ticks_msec()
	var new_pid_list := RunningProcess.get_pid_list()
	var inactive_pid := PackedStringArray()
	
	for pid in pid_path_table:
		if new_pid_list.has(pid) : continue
		inactive_pid.append(pid)
	
	for pid in inactive_pid:
		var path := pid_path_table[pid]
		var path_pid_list: PackedStringArray = path_pid_list_table.get(path, PackedStringArray())
		
		path_pid_list.erase(pid)
		pid_path_table.erase(pid)
		
		if path.is_empty() == false:
			_add_item(path, false)
	
	# These are new pid's which don't exist yet in pid_path_table.
	var fresh_pid_list := PackedStringArray()
	
	for pid in new_pid_list:
		if pid_path_table.has(pid) : continue
		fresh_pid_list.append(pid)
	
	var fresh_path_list := RunningProcess.pid_to_path_list(fresh_pid_list)
	
	for i in range(fresh_path_list.size()):
		var path := fresh_path_list[i]
		var pid := fresh_pid_list[i]
		
		# We still add empty pid to the cache in order to not use expensive readlink on them again.
		pid_path_table[pid] = path
		
		if path.is_empty() == false:
			_add_item(path, true)
			
			var path_pid_list: PackedStringArray = path_pid_list_table.get(path, PackedStringArray())
			path_pid_list.append(pid)
			path_pid_list_table[path] = path_pid_list
	
	var elapsed := Time.get_ticks_msec() - start
	print_verbose("Refresh execution time (msec): %d" % elapsed)
	
	var process_path := presence_config.process_path
	var new_selected_running := _is_path_running(process_path)
	
	if new_selected_running != _is_selected_running or process_option.selected != _selected_process_item:
		_selected_process_item = process_option.selected
		_is_selected_running = new_selected_running
		_start_time = 0
		update_activity()


func _is_path_running(path: String) -> bool:
	var path_pid_list: PackedStringArray = path_pid_list_table.get(path, PackedStringArray())
	
	return path_pid_list.is_empty() == false


# This can be used to add new process item or update existing one.
func _add_item(process_path: String, is_active: bool) -> int:
	var prefix := "Active" if is_active else "Inactive"
	var filename := process_path.get_file()
	var item_text := "%s: %s" % [prefix, filename]
	
	if path_option_id_table.has(process_path):
		var option_id = path_option_id_table.get(process_path)
		process_option.set_item_text(option_id, item_text)
		return option_id
	
	var index := process_option.item_count
	process_option.add_item(item_text)
	process_option.set_item_metadata(index, process_path)
	process_option.set_item_tooltip(index, process_path)
	path_option_id_table[process_path] = index
	
	return index


func _on_app_id_edit_editing_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		presence_config.app_id = app_id_edit.text


func _on_app_name_edit_editing_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		presence_config.app_name = app_name_edit.text


func _on_process_option_item_selected(index: int) -> void:
	prints("Index", index)
	var path = process_option.get_item_metadata(index)
	
	if path is String:
		presence_config.process_path = path
	
	else:
		presence_config.process_path = ""
	
	# Temporary workaround to make process option behavior consistent.
	# However, this should not be considered as an intended feature.
	update_activity() 


func _on_details_edit_editing_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		presence_config.details = details_edit.text


func _on_state_edit_editing_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		presence_config.state = state_edit.text


func _on_large_image_edit_editing_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		presence_config.assets_large_image = large_image_edit.text


func _on_small_image_edit_editing_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		presence_config.assets_small_image = small_image_edit.text


func _on_enable_button_toggled(toggled_on: bool) -> void:
	prints("Enabled button", toggled_on)
	
	if toggled_on == false and is_instance_valid(discord_presence) == false:
		push_error("Presence not found when toggling off enable.")
	
	_start_time = 0
	presence_config.is_enabled = toggled_on


func _on_update_button_pressed() -> void:
	update_activity()


func update_activity() -> void:
	# This allows empty paths to pass as allowed
	var is_process_allowed := presence_config.process_path.is_empty() or _is_selected_running
	
	# If this is printing too often, then something is excessively calling it.
	prints("Update activity:", is_process_allowed)
	
	if presence_config.is_enabled == false or is_process_allowed == false:
		if is_instance_valid(discord_presence):
			discord_presence.clear_activity()
			discord_presence.queue_free()
		
		return
	
	var app_id := app_id_edit.text.strip_escapes().strip_edges()
	
	# This applies the default values for app id.
	if app_id.is_empty() : app_id = DEFAULT_APP_ID
	
	if is_instance_valid(discord_presence):
		if discord_presence.app_id != app_id:
			discord_presence.queue_free()
			discord_presence = null
			prints("Cleared")
	
	# Check again incase it was deleted.
	if is_instance_valid(discord_presence) == false:
		discord_presence = DiscordRichPresence.new()
		discord_presence.app_id = app_id
		add_child(discord_presence)
	
	var app_name := app_name_edit.text
	var details := details_edit.text
	var state := state_edit.text
	
	# This is the only place where the start time should be assigned a non zero value.
	# Other locations should only reset it to 0.
	if _start_time == 0:
		_start_time = int(Time.get_unix_time_from_system())
	
	var activity_table := {
		"timestamps" : {
			"start" : _start_time
		},
		"assets" : {}
	}
	
	if app_name.is_empty() == false:
		activity_table["name"] = app_name
	
	if details.is_empty() == false:
		activity_table["details"] = details
	
	if state.is_empty() == false:
		activity_table["state"] = state
	
	if large_image_edit.text.is_empty() == false:
		activity_table["assets"]["large_image"] = large_image_edit.text
	
	if small_image_edit.text.is_empty() == false:
		activity_table["assets"]["small_image"] = small_image_edit.text
	
	discord_presence.set_activity(activity_table)


func _on_refresh_timer_timeout() -> void:
	refresh()


func _on_about_button_pressed() -> void:
	about.show()
