package nvim.type.lsp;

/**
	Information about the client
	
**/
@:structInit class ClientInfo {
	/**
		
		The name of the client as defined by the client.
	**/
	extern public var name : String;

	/**
		
		The client's version as defined by the client.
	**/
	@:optional
	extern public var version : Null<String>;

}