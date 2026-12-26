package nvim.type.vim.diagnostic.fromqflist;

/**
	 Configuration table with the following keys:
**/
@:structInit class Opts {
	/**
		 @inlinedoc
		
		 When true, items with valid=0 are appended to the previous valid item's
		 message with a newline. (default: false)
	**/
	@:optional
	extern public var merge_lines : Null<Bool>;

}