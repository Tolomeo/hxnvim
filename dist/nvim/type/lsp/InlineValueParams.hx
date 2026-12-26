package nvim.type.lsp;

/**
	A parameter literal used in inline value requests.
	
**/
@:structInit class InlineValueParams {
	/**
		
		Additional information about the context in which inline values were
		requested.
	**/
	extern public var context : nvim.type.lsp.InlineValueContext;

	/**
		
		The document range for which inline values should be computed.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The text document.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}