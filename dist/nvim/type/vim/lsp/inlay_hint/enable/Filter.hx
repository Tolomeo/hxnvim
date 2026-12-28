package nvim.type.vim.lsp.inlay_hint.enable;

/**
	 Optional filters |kwargs|, or `nil` for all.
**/
@:structInit class Filter {
	/**
		 @inlinedoc
		 Buffer number, or 0 for current buffer, or nil for all.
	**/
	extern public var bufnr : Null<Int>;

}