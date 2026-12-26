package nvim.type.lsp;

@:structInit class DeclarationClientCapabilities {
	/**
		
		Whether declaration supports dynamic registration. If this is set to `true`
		the client supports the new `DeclarationRegistrationOptions` return value
		for the corresponding server capability as well.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client supports additional metadata in the form of declaration links.
	**/
	@:optional
	extern public var linkSupport : Null<Bool>;

}