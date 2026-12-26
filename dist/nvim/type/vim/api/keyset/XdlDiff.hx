package nvim.type.vim.api.keyset;

@:structInit class XdlDiff {
	@:optional
	extern public var algorithm : Null<String>;

	@:optional
	extern public var ctxlen : Null<Int>;

	@:optional
	extern public var ignore_blank_lines : Null<Bool>;

	@:optional
	extern public var ignore_cr_at_eol : Null<Bool>;

	@:optional
	extern public var ignore_whitespace : Null<Bool>;

	@:optional
	extern public var ignore_whitespace_change : Null<Bool>;

	@:optional
	extern public var ignore_whitespace_change_at_eol : Null<Bool>;

	@:optional
	extern public var indent_heuristic : Null<Bool>;

	@:optional
	extern public var interhunkctxlen : Null<Int>;

	@:optional
	extern public var linematch : Null<haxe.extern.EitherType<Bool, Int>>;

	@:optional
	extern public var on_hunk : Null<(start_a:Int, count_a:Int, start_b:Int, count_b:Int) -> Null<Int>>;

	@:optional
	extern public var result_type : Null<String>;

}