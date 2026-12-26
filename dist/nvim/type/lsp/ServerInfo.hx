package nvim.type.lsp;

/**
	Information about the server
	
**/
@:structInit class ServerInfo {
	/**
		
		The name of the server as defined by the server.
	**/
	extern public var name : String;

	/**
		
		The server's version as defined by the server.
	**/
	@:optional
	extern public var version : Null<String>;

}