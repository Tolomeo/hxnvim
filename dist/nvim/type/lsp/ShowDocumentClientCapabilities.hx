package nvim.type.lsp;

/**
	Client capabilities for the showDocument request.
	
**/
@:structInit class ShowDocumentClientCapabilities {
	/**
		
		The client has support for the showDocument
		request.
	**/
	extern public var support : Bool;

}