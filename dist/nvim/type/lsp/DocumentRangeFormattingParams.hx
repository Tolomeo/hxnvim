package nvim.type.lsp;

/**
	The parameters of a {@link DocumentRangeFormattingRequest}.
**/
@:structInit class DocumentRangeFormattingParams {
	/**
		
		The format options
	**/
	extern public var options : nvim.type.lsp.FormattingOptions;

	/**
		
		The range to format
	**/
	extern public var range : nvim.type.lsp.Range;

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