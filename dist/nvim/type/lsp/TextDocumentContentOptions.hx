package nvim.type.lsp;

/**
	Text document content provider options.
	
**/
@:structInit class TextDocumentContentOptions {
	/**
		
		The schemes for which the server provides content.
	**/
	extern public var schemes : lua.Table<Int, String>;

}