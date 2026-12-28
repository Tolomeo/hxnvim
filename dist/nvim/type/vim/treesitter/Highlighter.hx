package nvim.type.vim.treesitter;

@:structInit class Highlighter {
	extern public var _conceal_checked : lua.Table<Int, Bool>;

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

	/**
		 @nodoc
		 Removes all internal references to the highlighter
	**/
	extern public function destroy():Dynamic;

	extern private function for_each_highlight_state(fn:(state:nvim.type.vim.treesitter.highlighter.State) -> Dynamic):Dynamic;

	/**
		 Gets the query used for @param lang
		
		@*param* `lang` — Language used by the highlighter.
	**/
	extern public function get_query(lang:String):nvim.type.vim.treesitter.highlighter.Query;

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
	private extern function __on_changedtree(changes:lua.Table<Int, nvim.type.Range6>):Dynamic;

	inline private function on_changedtree(changes:Array<nvim.type.Range6>):Dynamic {
		final changes:nvim.helper.Native.LuaArray<nvim.type.Range6> = changes;
		return __on_changedtree(changes);
	}

	extern private function on_detach():Dynamic;

	extern private var orig_spelloptions : String;

	/**
		 A map from window ID to whether we are currently parsing that window asynchronously
	**/
	extern public var parsing : Bool;

	/**
		@*param* `erow` — exclusive
	**/
	extern private function prepare_highlight_states(srow:Int, erow:Int):Dynamic;

	extern private var redraw_count : Int;

	extern public var tree : nvim.type.vim.treesitter.LanguageTree;

}