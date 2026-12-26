package nvim.type.lsp;

/**
	Text document content provider registration options.
	
**/
@:structInit class TextDocumentContentRegistrationOptions {
	/**
		
		The id used to register the request. The id can be used to deregister
		the request again. See also Registration#id.
	**/
	@:optional
	extern public var id : Null<String>;

	/**
		
		The schemes for which the server provides content.
	**/
	extern public var schemes : lua.Table<Int, String>;

}