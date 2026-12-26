package nvim.type.lsp;

/**
	The result returned from an initialize request.
**/
@:structInit class InitializeResult {
	/**
		
		The capabilities the language server provides.
	**/
	extern public var capabilities : nvim.type.lsp.ServerCapabilities;

	/**
		
		Information about the server.
		
	**/
	@:optional
	extern public var serverInfo : Null<nvim.type.lsp.ServerInfo>;

}