package nvim.type.lsp;

/**
	Parameters for a {@link DocumentSymbolRequest}.
**/
@:structInit class DocumentSymbolParams {
	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		The text document.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}