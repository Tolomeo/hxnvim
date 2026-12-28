package nvim.type.lsp;

/**
	Client capabilities of a {@link DocumentOnTypeFormattingRequest}.
**/
@:structInit class DocumentOnTypeFormattingClientCapabilities {
	/**
		
		Whether on type formatting supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

}