package nvim.type.vim.treesitter.highlighter;

@:structInit class State {
	extern public var highlighter_query : nvim.type.vim.treesitter.highlighter.Query;

	@:optional
	extern public var iter : Null<nvim.type.vim.treesitter.highlighter.Iter>;

	extern public var next_col : Int;

	extern public var next_row : Int;

	extern public var tstree : nvim.type.TSTree;

}