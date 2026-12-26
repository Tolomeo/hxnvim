package nvim.type.vim.api.keyset.eval_statusline_ret;

@:structInit class Highlight {
	extern public var group : String;

	extern public var groups : lua.Table<Int, String>;

	extern public var start : Int;

}