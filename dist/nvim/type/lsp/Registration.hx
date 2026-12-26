package nvim.type.lsp;

/**
	General parameters to register for a notification or to register a provider.
**/
@:structInit class Registration {
	/**
		
		The id used to register the request. The id can be used to deregister
		the request again.
	**/
	extern public var id : String;

	/**
		
		The method / capability to register for.
	**/
	extern public var method : nvim.type.vim.lsp.protocol.Method;

	/**
		
		Options necessary for the registration.
	**/
	@:optional
	extern public var registerOptions : Null<nvim.type.lsp.LSPAny>;

}