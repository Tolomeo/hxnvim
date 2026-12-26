package nvim.type.lsp;

/**
	A parameter literal used in requests to pass a text document and a position inside that
	document.
**/
@:structInit class TextDocumentPositionParams {
	/**
		
		The position inside the text document.
	**/
	extern public var position : nvim.type.lsp.Position;

	/**
		
		The text document.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

}