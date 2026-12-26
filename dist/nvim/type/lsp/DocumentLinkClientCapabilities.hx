package nvim.type.lsp;

/**
	The client capabilities of a {@link DocumentLinkRequest}.
**/
@:structInit class DocumentLinkClientCapabilities {
	/**
		
		Whether document link supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the client supports the `tooltip` property on `DocumentLink`.
		
	**/
	@:optional
	extern public var tooltipSupport : Null<Bool>;

}