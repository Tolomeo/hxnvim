package nvim.type.vim.api.keyset;

@:structInit class SetDecorationProvider {
	extern public var _on_conceal_line : Null<(_:String) -> Dynamic>;

	extern public var _on_hl_def : Null<(_:String) -> Dynamic>;

	extern public var _on_spell_nav : Null<(_:String) -> Dynamic>;

	extern public var on_buf : Null<(_:String, bufnr:Int, tick:Int) -> Dynamic>;

	extern public var on_end : Null<(_:String, tick:Int) -> Dynamic>;

	extern public var on_line : Null<(_:String, winid:Int, bufnr:Int, row:Int) -> Null<Bool>>;

	extern public var on_range : Null<(_:String, winid:Int, bufnr:Int, start_row:Int, start_col:Int, end_row:Int, end_col:Int) -> Null<Bool>>;

	extern public var on_start : Null<(_:String, tick:Int) -> Null<Bool>>;

	extern public var on_win : Null<(_:String, winid:Int, bufnr:Int, toprow:Int, botrow:Int) -> Null<Bool>>;

}