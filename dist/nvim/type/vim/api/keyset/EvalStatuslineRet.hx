package nvim.type.vim.api.keyset;

@:structInit class EvalStatuslineRet {
	extern public var highlights : lua.Table<Int, nvim.type.vim.api.keyset.eval_statusline_ret.Highlight>;

	extern public var str : String;

	extern public var width : Int;

}