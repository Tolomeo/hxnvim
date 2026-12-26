package nvim.type.vim.snippet;

@:structInit class ShiftTabKeymaps {
	@:optional
	extern public var i : Null<lua.Table<String, Any>>;

	@:optional
	extern public var s : Null<lua.Table<String, Any>>;

}

@:structInit class TabKeymaps {
	@:optional
	extern public var i : Null<lua.Table<String, Any>>;

	@:optional
	extern public var s : Null<lua.Table<String, Any>>;

}

@:structInit class Session {
	extern public var bufnr : Int;

	extern public var current_tabstop : nvim.type.vim.snippet.Tabstop;

	extern public var extmark_id : Int;

	@:native("get_dest_index")
	private extern function __get_dest_index(self:nvim.type.vim.snippet.Session, direction:nvim.type.vim.snippet.Direction):Null<Int>;

	/**
		 Returns the destination tabstop index when jumping in the given direction.
		
		
		```lua
		direction:
		    | -1
		    | 1
		```
	**/
	inline private function get_dest_index(self:nvim.type.vim.snippet.Session, direction:nvim.type.vim.snippet.Direction):Null<Int> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Session> = self;
		final direction:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Direction> = direction;
		return __get_dest_index(self, direction);
	}

	/**
		 Creates a new snippet session in the current buffer.
	**/
	@:luaDotMethod
	@:native("new")
	extern private function new_(buf:Int, snippet_extmark:Int, tabstop_data:lua.Table<Int, lua.Table<Int, { var placement : Int; var range : nvim.type.Range4; @:optional
	var choices : Null<lua.Table<Int, String>>; }>>):nvim.type.vim.snippet.Session;

	@:native("set_gravity")
	private extern function __set_gravity(self:nvim.type.vim.snippet.Session):Dynamic;

	/**
		 Sets the right gravity for all the tabstops.
	**/
	inline private function set_gravity(self:nvim.type.vim.snippet.Session):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Session> = self;
		return __set_gravity(self);
	}

	extern public var shift_tab_keymaps : ShiftTabKeymaps;

	extern public var tab_keymaps : TabKeymaps;

	extern public var tabstop_placements : lua.Table<Int, Int>;

	extern public var tabstops : lua.Table<Int, lua.Table<Int, nvim.type.vim.snippet.Tabstop>>;

}