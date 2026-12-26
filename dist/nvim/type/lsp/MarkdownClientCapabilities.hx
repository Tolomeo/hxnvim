package nvim.type.lsp;

/**
	Client capabilities specific to the used markdown parser.
	
**/
@:structInit class MarkdownClientCapabilities {
	/**
		
		A list of HTML tags that the client allows / supports in
		Markdown.
		
	**/
	@:optional
	extern public var allowedTags : Null<lua.Table<Int, String>>;

	/**
		
		The name of the parser.
	**/
	extern public var parser : String;

	/**
		
		The version of the parser.
	**/
	@:optional
	extern public var version : Null<String>;

}