package nvim.type.vim.lsp.semantic_tokens.highlight_token;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Priority for the applied extmark.
		 (Default: `vim.hl.priorities.semantic_tokens + 3`)
	**/
	@:optional
	extern public var priority : Null<Int>;

}