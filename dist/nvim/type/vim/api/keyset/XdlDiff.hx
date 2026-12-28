package nvim.type.vim.api.keyset;

@:structInit class XdlDiff {
	extern public var algorithm : Null<String>;

	extern public var ctxlen : Null<Int>;

	extern public var ignore_blank_lines : Null<Bool>;

	extern public var ignore_cr_at_eol : Null<Bool>;

	extern public var ignore_whitespace : Null<Bool>;

	extern public var ignore_whitespace_change : Null<Bool>;

	extern public var ignore_whitespace_change_at_eol : Null<Bool>;

	extern public var indent_heuristic : Null<Bool>;

	extern public var interhunkctxlen : Null<Int>;

	extern public var linematch : Null<haxe.extern.EitherType<Bool, Int>>;

	extern public var on_hunk : Null<(start_a:Int, count_a:Int, start_b:Int, count_b:Int) -> Null<Int>>;

	extern public var result_type : Null<String>;

}