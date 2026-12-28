package nvim.type.vim.text.diff;

/**
	 Optional parameters:
**/
@:structInit class Opts {
	/**
		
		 Diff algorithm to use. Values:
		   - `myers`: the default algorithm
		   - `minimal`: spend extra time to generate the smallest possible diff
		   - `patience`: patience diff algorithm
		   - `histogram`: histogram diff algorithm
		 (default: `'myers'`)
	**/
	extern public var algorithm : Null<String>;

	/**
		Context length
	**/
	extern public var ctxlen : Null<Int>;

	/**
		Ignore blank lines
	**/
	extern public var ignore_blank_lines : Null<Bool>;

	/**
		Ignore carriage return at end-of-line
	**/
	extern public var ignore_cr_at_eol : Null<Bool>;

	/**
		Ignore whitespace
	**/
	extern public var ignore_whitespace : Null<Bool>;

	/**
		Ignore whitespace change
	**/
	extern public var ignore_whitespace_change : Null<Bool>;

	/**
		Ignore whitespace change at end-of-line.
	**/
	extern public var ignore_whitespace_change_at_eol : Null<Bool>;

	/**
		Use the indent heuristic for the internal diff library.
	**/
	extern public var indent_heuristic : Null<Bool>;

	/**
		Inter hunk context length
	**/
	extern public var interhunkctxlen : Null<Int>;

	/**
		
		 Run linematch on the resulting hunks from xdiff. When integer, only hunks
		 upto this size in lines are run through linematch.
		 Requires `result_type = indices`, ignored otherwise.
	**/
	extern public var linematch : Null<haxe.extern.EitherType<Bool, Int>>;

	/**
		 @inlinedoc
		
		 Invoked for each hunk in the diff. Return a negative number
		 to cancel the callback for any remaining hunks.
		 Arguments:
		   - `start_a` (`integer`): Start line of hunk in {a}.
		   - `count_a` (`integer`): Hunk size in {a}.
		   - `start_b` (`integer`): Start line of hunk in {b}.
		   - `count_b` (`integer`): Hunk size in {b}.
	**/
	extern public var on_hunk : Null<(start_a:Int, count_a:Int, start_b:Int, count_b:Int) -> Null<Int>>;

	/**
		
		 Form of the returned diff:
		   - `unified`: String in unified format.
		   - `indices`: Array of hunk locations.
		 Note: This option is ignored if `on_hunk` is used.
		 (default: `'unified'`)
	**/
	extern public var result_type : Null<String>;

}