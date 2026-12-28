package nvim.type.vim.snippet;

@:structInit class ShiftTabKeymaps {
	extern public var i : Null<lua.Table<String, Any>>;

	extern public var s : Null<lua.Table<String, Any>>;

}

@:structInit class TabKeymaps {
	extern public var i : Null<lua.Table<String, Any>>;

	extern public var s : Null<lua.Table<String, Any>>;

}

@:structInit class Session {
	extern public var bufnr : Int;

	extern public var current_tabstop : nvim.type.vim.snippet.Tabstop;

	extern public var extmark_id : Int;

	@:native("get_dest_index")
	private extern function __get_dest_index(direction:nvim.type.vim.snippet.Direction):Null<Int>;

	/**
		 Returns the destination tabstop index when jumping in the given direction.
		
		
		```lua
		direction:
		    | -1
		    | 1
		```
	**/
	inline private function get_dest_index(direction:nvim.type.vim.snippet.Direction):Null<Int> {
		final direction:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Direction> = direction;
		return __get_dest_index(direction);
	}

	/**
		 Creates a new snippet session in the current buffer.
	**/
	@:luaDotMethod
	@:native("new")
	extern private function new_(buf:Int, snippet_extmark:Int, tabstop_data:lua.Table<Int, lua.Table<Int, { var placement : Int; var range : nvim.type.Range4; @:optional
	var choices : Null<lua.Table<Int, String>>; }>>):nvim.type.vim.snippet.Session;

	/**
		 Sets the right gravity for all the tabstops.
	**/
	extern private function set_gravity():Dynamic;

	extern public var shift_tab_keymaps : ShiftTabKeymaps;

	extern public var tab_keymaps : TabKeymaps;

	extern public var tabstop_placements : lua.Table<Int, Int>;

	extern public var tabstops : lua.Table<Int, lua.Table<Int, nvim.type.vim.snippet.Tabstop>>;

}