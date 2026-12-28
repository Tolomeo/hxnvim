package nvim.type.lsp;

/**
	Parameters for a {@link ReferencesRequest}.
**/
@:structInit class ReferenceParams {
	extern public var context : nvim.type.lsp.ReferenceContext;

	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		The position inside the text document.
	**/
	extern public var position : nvim.type.lsp.Position;

	/**
		
		The text document.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}