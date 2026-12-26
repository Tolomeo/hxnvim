package nvim.type.lsp;

/**
	A parameter literal used in inline completion requests.
	
**/
@:structInit class InlineCompletionParams {
	/**
		
		Additional information about the context in which inline completions were
		requested.
	**/
	extern public var context : nvim.type.lsp.InlineCompletionContext;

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
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}