package nvim.type.lsp;

/**
	Parameters for the `workspace/textDocumentContent/refresh` request.
	
**/
@:structInit class TextDocumentContentRefreshParams {
	/**
		
		The uri of the text document to refresh.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

}