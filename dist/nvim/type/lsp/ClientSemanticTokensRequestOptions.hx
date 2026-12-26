package nvim.type.lsp;

@:structInit class ClientSemanticTokensRequestOptions {
	/**
		
		The client will send the `textDocument/semanticTokens/full` request if
		the server provides a corresponding handler.
	**/
	@:optional
	extern public var full : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.ClientSemanticTokensRequestFullDelta>>;

	/**
		
		The client will send the `textDocument/semanticTokens/range` request if
		the server provides a corresponding handler.
	**/
	@:optional
	extern public var range : Null<haxe.extern.EitherType<Bool, nvim.type.lsp._anonym2.Range>>;

}