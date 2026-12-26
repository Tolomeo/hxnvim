package nvim.type.lsp;

/**
	Client Capabilities for a {@link DocumentHighlightRequest}.
**/
@:structInit class DocumentHighlightClientCapabilities {
	/**
		
		Whether document highlight supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

}