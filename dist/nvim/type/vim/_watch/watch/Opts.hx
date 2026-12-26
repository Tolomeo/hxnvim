package nvim.type.vim._watch.watch;

@:structInit class Opts {
	/**
		ms
	**/
	@:optional
	extern public var debounce : Null<Int>;

	/**
		
		 An |lpeg| pattern. Only changes to files and directories whose full path does
		 not match the pattern will be reported. Matches against both files and
		 directories. When nil, matches nothing.
	**/
	@:optional
	extern public var exclude_pattern : Null<nvim.type.vim.lpeg.Pattern>;

	/**
		
		 An |lpeg| pattern. Only changes to files whose full paths match the pattern
		 will be reported. Only matches against non-directoriess, all directories will
		 be watched for new potentially-matching files. exclude_pattern can be used to
		 filter out directories. When nil, matches any file name.
	**/
	@:optional
	extern public var include_pattern : Null<nvim.type.vim.lpeg.Pattern>;

	@:optional
	extern public var uvflags : Null<nvim.type.uv.fs_event_start.Flags>;

}