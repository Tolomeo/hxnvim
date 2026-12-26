package nvim.type.lsp;

/**
	An item to transfer a text document from the client to the
	server.
**/
@:structInit class TextDocumentItem {
	/**
		
		The text document's language identifier.
	**/
	extern public var languageId : nvim.type.lsp.LanguageKind;

	/**
		
		The content of the opened text document.
	**/
	extern public var text : String;

	/**
		
		The text document's uri.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

	/**
		
		The version number of this document (it will increase after each
		change, including undo/redo).
	**/
	extern public var version : Int;

}