package nvim.type.vim.lsp.on_type_formatting.enable;

/**
	 Optional filters |kwargs|:
	 @inlinedoc
**/
@:structInit class Filter {
	/**
		Client ID, or `nil` for all.
	**/
	extern public var client_id : Null<Int>;

}