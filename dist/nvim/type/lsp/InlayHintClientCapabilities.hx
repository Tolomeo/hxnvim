package nvim.type.lsp;

/**
	Inlay hint client capabilities.
	
**/
@:structInit class InlayHintClientCapabilities {
	/**
		
		Whether inlay hints support dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Indicates which properties a client can resolve lazily on an inlay
		hint.
	**/
	@:optional
	extern public var resolveSupport : Null<nvim.type.lsp.ClientInlayHintResolveOptions>;

}