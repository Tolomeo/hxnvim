package nvim.type.vim.api.keyset;

@:structInit class BufAttach {
	@:optional
	extern public var on_bytes : Null<(_:String, bufnr:Int, changedtick:Int, start_row:Int, start_col:Int, start_byte:Int, old_end_row:Int, old_end_col:Int, old_end_byte:Int, new_end_row:Int, new_end_col:Int, new_end_byte:Int) -> Null<Bool>>;

	@:optional
	extern public var on_changedtick : Null<(_:String, bufnr:Int, changedtick:Int) -> Dynamic>;

	@:optional
	extern public var on_detach : Null<(_:String, bufnr:Int) -> Dynamic>;

	@:optional
	extern public var on_lines : Null<(_:String, bufnr:Int, changedtick:Int, first:Int, last_old:Int, last_new:Int, byte_count:Int, ?deleted_codepoints:Int, ?deleted_codeunits:Int) -> Null<Bool>>;

	@:optional
	extern public var on_reload : Null<(_:String, bufnr:Int) -> Dynamic>;

	@:optional
	extern public var preview : Null<Bool>;

	@:optional
	extern public var utf_sizes : Null<Bool>;

}