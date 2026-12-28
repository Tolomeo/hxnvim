package nvim.type.lsp;

/**
	Client capabilities of a {@link DocumentRangeFormattingRequest}.
**/
@:structInit class DocumentRangeFormattingClientCapabilities {
	/**
		
		Whether range formatting supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the client supports formatting multiple ranges at once.
		
	**/
	extern public var rangesSupport : Null<Bool>;

}