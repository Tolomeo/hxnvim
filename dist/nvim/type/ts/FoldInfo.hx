package nvim.type.ts;

/**
	Treesitter folding is done in two steps:
	(1) compute the fold levels with the syntax tree and cache the result (`compute_folds_levels`)
	(2) evaluate foldexpr for each window, which reads from the cache (`foldupdate`)
**/
@:structInit class FoldInfo {
	/**
		@*param* `erow` — 0-indexed, exclusive
	**/
	extern private function add_range(srow:Int, erow:Int):Dynamic;

	extern private function do_foldupdate(bufnr:Any):Dynamic;

	/**
		 Update the folds in the windows that contain the buffer and use expr foldmethod (assuming that
		 the user doesn't use different foldexpr for the same buffer).
		
		 Nvim usually automatically updates folds when text changes, but it doesn't work here because
		 FoldInfo update is scheduled. So we do it manually.
		
		@*param* `erow` — 0-indexed, exclusive
	**/
	extern private function foldupdate(bufnr:Any, srow:Int, erow:Int):Dynamic;

	/**
		
		The range on which to evaluate foldexpr.
		When in insert mode, the evaluation is deferred to InsertLeave.
	**/
	extern public var foldupdate_range : Null<nvim.type.Range2>;

	/**
		the cached foldexpr result for each line
	**/
	extern public var levels : lua.Table<Int, String>;

	/**
		the cached raw fold levels
	**/
	extern public var levels0 : lua.Table<Int, Int>;

	@:luaDotMethod
	@:native("new")
	extern private function new_(buf:Int):nvim.type.ts.FoldInfo;

	/**
		
		The range edited since the last invocation of the callback scheduled in on_bytes.
		Should compute fold levels in this range.
	**/
	extern public var on_bytes_range : Null<nvim.type.Range2>;

	/**
		
		The treesitter parser associated with this buffer.
	**/
	extern public var parser : Null<nvim.type.vim.treesitter.LanguageTree>;

	/**
		@*param* `erow` — 0-indexed, exclusive
	**/
	extern private function remove_range(srow:Int, erow:Int):Dynamic;

}