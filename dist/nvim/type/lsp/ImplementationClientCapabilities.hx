package nvim.type.lsp;

@:structInit class ImplementationClientCapabilities {
	/**
		
		Whether implementation supports dynamic registration. If this is set to `true`
		the client supports the new `ImplementationRegistrationOptions` return value
		for the corresponding server capability as well.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client supports additional metadata in the form of definition links.
		
	**/
	@:optional
	extern public var linkSupport : Null<Bool>;

}