package nvim.type.vim.snippet;

@:structInit class Tabstop {
	extern public var bufnr : Int;

	@:optional
	extern public var choices : Null<lua.Table<Int, String>>;

	extern public var extmark_id : Int;

	@:native("get_range")
	private extern function __get_range(self:nvim.type.vim.snippet.Tabstop):nvim.type.Range4;

	/**
		 Returns the tabstop's range.
	**/
	inline private function get_range(self:nvim.type.vim.snippet.Tabstop):nvim.type.Range4 {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Tabstop> = self;
		return __get_range(self);
	}

	@:native("get_text")
	private extern function __get_text(self:nvim.type.vim.snippet.Tabstop):String;

	/**
		 Returns the text spanned by the tabstop.
	**/
	inline private function get_text(self:nvim.type.vim.snippet.Tabstop):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Tabstop> = self;
		return __get_text(self);
	}

	extern public var index : Int;

	@:luaDotMethod
	@:native("new")
	private extern function __new_(index:Int, buf:Int, placement:Int, range:nvim.type.Range4, ?choices:lua.Table<Int, String>):nvim.type.vim.snippet.Tabstop;

	/**
		 Creates a new tabstop.
	**/
	inline private function new_(index:Int, buf:Int, placement:Int, range:nvim.type.Range4, ?choices:Array<String>):nvim.type.vim.snippet.Tabstop {
		final range:nvim.helper.Native.LuaObject<nvim.type.Range4> = range;
		final choices:nvim.helper.Native.LuaArray<String> = choices;
		return __new_(index, buf, placement, range, choices);
	}

	extern public var placement : Int;

	@:native("set_gravity")
	private extern function __set_gravity(self:nvim.type.vim.snippet.Tabstop, target:nvim.type.vim.snippet.TabStopGravity):Dynamic;

	/**
		 Sets the right gravity of the tabstop's extmark.
		 Sets the active highlight group for current ("expand") tabstops
		
		
		```lua
		target:
		    | "expand" -- Expand the current tabstop on text insert
		    | "lock" -- The tabstop should NOT move on text insert
		    | "shift" -- The tabstop should move on text insert (default)
		```
	**/
	inline private function set_gravity(self:nvim.type.vim.snippet.Tabstop, target:nvim.type.vim.snippet.TabStopGravity):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Tabstop> = self;
		final target:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.TabStopGravity> = target;
		return __set_gravity(self, target);
	}

	@:native("set_text")
	private extern function __set_text(self:nvim.type.vim.snippet.Tabstop, text:String):Dynamic;

	/**
		 Sets the tabstop's text.
	**/
	inline private function set_text(self:nvim.type.vim.snippet.Tabstop, text:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.Tabstop> = self;
		return __set_text(self, text);
	}

}