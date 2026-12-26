package nvim.type.lsp;

/**
	Client Capabilities for a {@link DefinitionRequest}.
**/
@:structInit class DefinitionClientCapabilities {
	/**
		
		Whether definition supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client supports additional metadata in the form of definition links.
		
	**/
	@:optional
	extern public var linkSupport : Null<Bool>;

}