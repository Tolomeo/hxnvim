package nvim.type.lsp;

/**
	The parameters sent in a will save text document notification.
**/
@:structInit class WillSaveTextDocumentParams {
	/**
		
		The 'TextDocumentSaveReason'.
	**/
	extern public var reason : nvim.type.lsp.TextDocumentSaveReason;

	/**
		
		The document that will be saved.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

}