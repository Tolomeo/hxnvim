package nvim.type.lsp;

/**
	The parameters of a {@link DocumentFormattingRequest}.
**/
@:structInit class DocumentFormattingParams {
	/**
		
		The format options.
	**/
	extern public var options : nvim.type.lsp.FormattingOptions;

	/**
		
		The document to format.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}