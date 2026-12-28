package nvim.type.lsp;

/**
	Client capabilities of a {@link DocumentFormattingRequest}.
**/
@:structInit class DocumentFormattingClientCapabilities {
	/**
		
		Whether formatting supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

}