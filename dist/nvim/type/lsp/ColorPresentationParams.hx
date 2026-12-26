package nvim.type.lsp;

/**
	Parameters for a {@link ColorPresentationRequest}.
**/
@:structInit class ColorPresentationParams {
	/**
		
		The color to request presentations for.
	**/
	extern public var color : nvim.type.lsp.Color;

	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	@:optional
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		The range where the color would be inserted. Serves as a context.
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