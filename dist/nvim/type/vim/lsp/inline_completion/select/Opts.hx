package nvim.type.vim.lsp.inline_completion.select;

@:structInit class Opts {
	/**
		
		 (default: current buffer)
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		
		 The number of candidates to move by.
		 A positive integer moves forward by {count} candidates,
		 while a negative integer moves backward by {count} candidates.
		 (default: v:count1)
	**/
	@:optional
	extern public var count : Null<Int>;

	/**
		
		 Whether to loop around file or not. Similar to 'wrapscan'.
		 (default: `true`)
	**/
	@:optional
	extern public var wrap : Null<Bool>;

}