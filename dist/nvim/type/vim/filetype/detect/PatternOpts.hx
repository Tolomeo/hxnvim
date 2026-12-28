package nvim.type.vim.filetype.detect;

@:structInit class PatternOpts {
	/**
		End line number for matching, defaults to -1 (last line).
	**/
	extern public var end_lnum : Null<Int>;

	/**
		ignore case when matching.
	**/
	extern public var ignore_case : Null<Bool>;

	/**
		Start line number for matching, defaults to 1.
	**/
	extern public var start_lnum : Null<Int>;

	/**
		use Vim regexes instead of Lua patterns.
	**/
	extern public var vim_regex : Null<Bool>;

}