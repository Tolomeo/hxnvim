package nvim.type.lsp;

/**
	The client capabilities of a {@link ExecuteCommandRequest}.
**/
@:structInit class ExecuteCommandClientCapabilities {
	/**
		
		Execute command supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

}