package nvim.type.vim.treesitter;

@:structInit class Highlighter {
	extern public var _conceal_checked : lua.Table<Int, Bool>;

	@:optional
	extern public var _conceal_line : Null<Bool>;

	/**
		 A map from window ID to highlight states.
		 This state is kept during rendering across each line update.
	**/
	extern private var _highlight_states : lua.Table<Int, nvim.type.vim.treesitter.highlighter.State>;

	@:luaDotMethod
	extern private function _on_conceal_line(_:Any, _:Any, buf:Int, row:Int):Dynamic;

	@:native("_on_range")
	@:luaDotMethod
	private extern function ___on_range(_:Any, _:Any, buf:Int, br:Int, bc:Int, er:Int, ec:Int, _:Any):nvim.helper.Multireturn<Null<Int>, Null<Int>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline private function _on_range(_:Any, _:Any, buf:Int, br:Int, bc:Int, er:Int, ec:Int, _:Any):nvim.helper.Multireturn.Return2<Null<Int>, Null<Int>> {
		return ___on_range(_, _, buf, br, bc, er, ec, _);
	}

	@:luaDotMethod
	extern private function _on_spell_nav(_:Any, _:Any, buf:Int, srow:Int, _:Any, erow:Int, _:Any):Dynamic;

	@:luaDotMethod
	extern public function _on_start():Dynamic;

	@:luaDotMethod
	extern private function _on_win(_:Any, _:Any, buf:Int, topline:Int, botline:Int):Bool;

	extern private var _queries : lua.Table<String, nvim.type.vim.treesitter.highlighter.Query>;

	extern public var active : lua.Table<Int, nvim.type.vim.treesitter.Highlighter>;

	extern public var bufnr : Int;

	@:native("destroy")
	private extern function __destroy(self:nvim.type.vim.treesitter.Highlighter):Dynamic;

	/**
		 @nodoc
		 Removes all internal references to the highlighter
	**/
	inline public function destroy(self:nvim.type.vim.treesitter.Highlighter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Highlighter> = self;
		return __destroy(self);
	}

	@:native("for_each_highlight_state")
	private extern function __for_each_highlight_state(self:nvim.type.vim.treesitter.Highlighter, fn:(state:nvim.type.vim.treesitter.highlighter.State) -> Dynamic):Dynamic;

	inline private function for_each_highlight_state(self:nvim.type.vim.treesitter.Highlighter, fn:(state:nvim.type.vim.treesitter.highlighter.State) -> Dynamic):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Highlighter> = self;
		return __for_each_highlight_state(self, fn);
	}

	@:native("get_query")
	private extern function __get_query(self:nvim.type.vim.treesitter.Highlighter, lang:String):nvim.type.vim.treesitter.highlighter.Query;

	/**
		 Gets the query used for @param lang
		
		@*param* `lang` — Language used by the highlighter.
	**/
	inline public function get_query(self:nvim.type.vim.treesitter.Highlighter, lang:String):nvim.type.vim.treesitter.highlighter.Query {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Highlighter> = self;
		return __get_query(self, lang);
	}

	@:luaDotMethod
	@:native("new")
	private extern function __new_(tree:nvim.type.vim.treesitter.LanguageTree, ?opts:Null<lua.Table.AnyTable>):nvim.type.vim.treesitter.Highlighter;

	/**
		
		 Creates a highlighter for `tree`.
		
		@*param* `tree` — parser object to use for highlighting
		
		@*param* `opts` — Configuration of the highlighter:
		
		           - queries table overwrite queries used by the highlighter
		
		@*return* `Created` — highlighter object
	**/
	inline public function new_(tree:nvim.type.vim.treesitter.LanguageTree, ?opts:Null<lua.Table.AnyTable>):nvim.type.vim.treesitter.Highlighter {
		final tree:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.LanguageTree> = tree;
		return __new_(tree, opts);
	}

	@:native("on_changedtree")
	private extern function __on_changedtree(self:nvim.type.vim.treesitter.Highlighter, changes:lua.Table<Int, nvim.type.Range6>):Dynamic;

	inline private function on_changedtree(self:nvim.type.vim.treesitter.Highlighter, changes:Array<nvim.type.Range6>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Highlighter> = self;
		final changes:nvim.helper.Native.LuaArray<nvim.type.Range6> = changes;
		return __on_changedtree(self, changes);
	}

	@:native("on_detach")
	private extern function __on_detach(self:nvim.type.vim.treesitter.Highlighter):Dynamic;

	inline private function on_detach(self:nvim.type.vim.treesitter.Highlighter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Highlighter> = self;
		return __on_detach(self);
	}

	extern private var orig_spelloptions : String;

	/**
		 A map from window ID to whether we are currently parsing that window asynchronously
	**/
	extern public var parsing : Bool;

	@:native("prepare_highlight_states")
	private extern function __prepare_highlight_states(self:nvim.type.vim.treesitter.Highlighter, srow:Int, erow:Int):Dynamic;

	/**
		@*param* `erow` — exclusive
	**/
	inline private function prepare_highlight_states(self:nvim.type.vim.treesitter.Highlighter, srow:Int, erow:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.treesitter.Highlighter> = self;
		return __prepare_highlight_states(self, srow, erow);
	}

	extern private var redraw_count : Int;

	extern public var tree : nvim.type.vim.treesitter.LanguageTree;

}