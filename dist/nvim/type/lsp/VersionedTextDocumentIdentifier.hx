package nvim.type.lsp;

/**
	A text document identifier to denote a specific version of a text document.
**/
@:structInit class VersionedTextDocumentIdentifier {
	/**
		
		The text document's uri.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

	/**
		
		The version number of this document.
	**/
	extern public var version : Int;

}