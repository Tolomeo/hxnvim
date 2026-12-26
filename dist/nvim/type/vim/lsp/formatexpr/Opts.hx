package nvim.type.vim.lsp.formatexpr;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 The timeout period for the formatting request.
		 (default: 500ms).
	**/
	extern public var timeout_ms : Int;

}