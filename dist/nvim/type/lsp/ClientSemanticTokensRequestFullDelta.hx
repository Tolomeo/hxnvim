package nvim.type.lsp;

@:structInit class ClientSemanticTokensRequestFullDelta {
	/**
		
		The client will send the `textDocument/semanticTokens/full/delta` request if
		the server provides a corresponding handler.
	**/
	@:optional
	extern public var delta : Null<Bool>;

}