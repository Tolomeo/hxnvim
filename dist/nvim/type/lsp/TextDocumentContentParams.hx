package nvim.type.lsp;

/**
	Parameters for the `workspace/textDocumentContent` request.
	
**/
@:structInit class TextDocumentContentParams {
	/**
		
		The uri of the text document.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

}