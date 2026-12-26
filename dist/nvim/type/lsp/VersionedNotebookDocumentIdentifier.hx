package nvim.type.lsp;

/**
	A versioned notebook document identifier.
	
**/
@:structInit class VersionedNotebookDocumentIdentifier {
	/**
		
		The notebook document's uri.
	**/
	extern public var uri : nvim.type.lsp.URI;

	/**
		
		The version number of this notebook document.
	**/
	extern public var version : Int;

}