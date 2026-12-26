package nvim.type.lsp;

/**
	The parameters sent in a close text document notification
**/
@:structInit class DidCloseTextDocumentParams {
	/**
		
		The document that was closed.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

}