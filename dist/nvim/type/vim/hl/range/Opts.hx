package nvim.type.vim.hl.range;

@:structInit class Opts {
	/**
		
		 Indicates whether the range is end-inclusive
		 (default: `false`)
	**/
	@:optional
	extern public var inclusive : Null<Bool>;

	/**
		
		 Highlight priority
		 (default: `vim.hl.priorities.user`)
	**/
	@:optional
	extern public var priority : Null<Int>;

	/**
		 @inlinedoc
		
		 Type of range. See [getregtype()]
		 (default: `'v'` i.e. charwise)
	**/
	@:optional
	extern public var regtype : Null<String>;

	/**
		
		 Time in ms before highlight is cleared
		 (default: -1 no timeout)
	**/
	@:optional
	extern public var timeout : Null<Int>;

}