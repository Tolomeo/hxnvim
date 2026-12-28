package nvim.type.vim.lsp.codelens.get;

/**
	 Optional filters |kwargs|:
**/
@:structInit class Filter {
	/**
		
		 Buffer handle, or 0 for current.
		 (default: 0)
	**/
	extern public var bufnr : Null<Int>;

	/**
		
		 Client ID, or nil for all.
		 (default: all)
	**/
	extern public var client_id : Null<Int>;

}