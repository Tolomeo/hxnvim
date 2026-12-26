package nvim.type.lsp;

/**
	Since 3.6.0
**/
@:structInit class TypeDefinitionClientCapabilities {
	/**
		
		Whether implementation supports dynamic registration. If this is set to `true`
		the client supports the new `TypeDefinitionRegistrationOptions` return value
		for the corresponding server capability as well.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client supports additional metadata in the form of definition links.
		
		Since 3.14.0
	**/
	@:optional
	extern public var linkSupport : Null<Bool>;

}