package nvim.type.lsp;

/**
	The parameters of a {@link RenameRequest}.
**/
@:structInit class RenameParams {
	/**
		
		The new name of the symbol. If the given name is not valid the
		request must return a {@link ResponseError} with an
		appropriate message set.
	**/
	extern public var newName : String;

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