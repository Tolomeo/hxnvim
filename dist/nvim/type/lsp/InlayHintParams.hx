package nvim.type.lsp;

/**
	A parameter literal used in inlay hint requests.
	
**/
@:structInit class InlayHintParams {
	/**
		
		The document range for which inlay hints should be computed.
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