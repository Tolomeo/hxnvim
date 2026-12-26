package nvim.type.vim.diagnostic;

/**
	 TODO: inherit from `vim.diagnostic.Opts`, implement its fields.
	 Optional filters |kwargs|, or `nil` for all.
**/
@:structInit class Filter {
	/**
		
		 Buffer number, or 0 for current buffer, or `nil` for all buffers.
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		 @inlinedoc
		
		 Diagnostic namespace, or `nil` for all.
	**/
	@:optional
	extern public var ns_id : Null<Int>;

}