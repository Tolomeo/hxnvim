package nvim.type.lsp;

/**
	General parameters to unregister a request or notification.
**/
@:structInit class Unregistration {
	/**
		
		The id used to unregister the request or notification. Usually an id
		provided during the register request.
	**/
	extern public var id : String;

	/**
		
		The method to unregister for.
	**/
	extern public var method : nvim.type.vim.lsp.protocol.Method;

}