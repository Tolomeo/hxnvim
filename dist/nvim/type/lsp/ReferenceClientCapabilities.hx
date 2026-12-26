package nvim.type.lsp;

/**
	Client Capabilities for a {@link ReferencesRequest}.
**/
@:structInit class ReferenceClientCapabilities {
	/**
		
		Whether references supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

}