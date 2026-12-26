package nvim.type.lsp;

/**
	The client capabilities of a {@link ExecuteCommandRequest}.
**/
@:structInit class ExecuteCommandClientCapabilities {
	/**
		
		Execute command supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

}