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

class_name Parser

extends RefCounted

const BOOL_TRUE_LIST := ["yes", "true", "1", "y", "enabled", "enable"]
const BOOL_FALSE_LIST := ["no", "false", "0", "n", "disabled", "disable", ""]


static func get_bool(variant: Variant, fallback := false) -> bool:
	var type := typeof(variant)
	
	match type:
		TYPE_BOOL, TYPE_FLOAT, TYPE_INT:
			return bool(variant)
		
		TYPE_STRING:
			var string := str(variant).strip_escapes().strip_edges().to_lower()
			
			if string.is_empty():
				return false
			
			if BOOL_TRUE_LIST.has(string):
				return true
			
			if BOOL_FALSE_LIST.has(string):
				return false
	
	return fallback
