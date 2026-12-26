package nvim.type.vim.lsp.inlay_hint.get;

@:structInit class Ret {
	/**
		 @inlinedoc
	**/
	extern public var bufnr : Int;

	extern public var client_id : Int;

	/**
		Inlay hint information.
		
	**/
	extern public var inlay_hint : nvim.type.lsp.InlayHint;

}