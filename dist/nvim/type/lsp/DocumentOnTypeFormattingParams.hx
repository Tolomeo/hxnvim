package nvim.type.lsp;

/**
	The parameters of a {@link DocumentOnTypeFormattingRequest}.
**/
@:structInit class DocumentOnTypeFormattingParams {
	/**
		
		The character that has been typed that triggered the formatting
		on type request. That is not necessarily the last character that
		got inserted into the document since the client could auto insert
		characters as well (e.g. like automatic brace completion).
	**/
	extern public var ch : String;

	/**
		
		The formatting options.
	**/
	extern public var options : nvim.type.lsp.FormattingOptions;

	/**
		
		The position around which the on type formatting should happen.
		This is not necessarily the exact position where the character denoted
		by the property `ch` got typed.
	**/
	extern public var position : nvim.type.lsp.Position;

	/**
		
		The document to format.
	**/
	extern public var textDocument : nvim.type.lsp.TextDocumentIdentifier;

}