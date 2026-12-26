package nvim.type.vim.lsp.capability.enable;

/**
	 Optional filters |kwargs|,
**/
@:structInit class Filter {
	/**
		
		 Buffer number, or 0 for current buffer, or nil for all.
		 (default: all)
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		
		 Client ID, or nil for all.
		 (default: all)
	**/
	@:optional
	extern public var client_id : Null<Int>;

}