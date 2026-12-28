package nvim.type.vim.snippet;

@:structInit class Tabstop {
	extern public var bufnr : Int;

	extern public var choices : Null<lua.Table<Int, String>>;

	extern public var extmark_id : Int;

	/**
		 Returns the tabstop's range.
	**/
	extern private function get_range():nvim.type.Range4;

	/**
		 Returns the text spanned by the tabstop.
	**/
	extern private function get_text():String;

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
	private extern function __set_gravity(target:nvim.type.vim.snippet.TabStopGravity):Dynamic;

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
	inline private function set_gravity(target:nvim.type.vim.snippet.TabStopGravity):Dynamic {
		final target:nvim.helper.Native.LuaObject<nvim.type.vim.snippet.TabStopGravity> = target;
		return __set_gravity(target);
	}

	/**
		 Sets the tabstop's text.
	**/
	extern private function set_text(text:String):Dynamic;

}