package nvim.type.lsp;

/**
	The client capabilities of a {@link DocumentLinkRequest}.
**/
@:structInit class DocumentLinkClientCapabilities {
	/**
		
		Whether document link supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the client supports the `tooltip` property on `DocumentLink`.
		
	**/
	extern public var tooltipSupport : Null<Bool>;

}