package nvim.type.lsp;

/**
	The parameters sent in an open text document notification
**/
@:structInit class DidOpenTextDocumentParams {
	/**
		
		The document that was opened.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentItem;

}