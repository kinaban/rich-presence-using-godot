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


func _ready() -> void:
	var start := Time.get_ticks_msec()
	var list := RunningProcess.get_path_list()
	var elapsed := Time.get_ticks_msec() - start
	
	prints("Elapsed (msec):", elapsed)
	prints("Size:", list.size())
	
	for i in list.size():
		prints(i, list[i])
	
