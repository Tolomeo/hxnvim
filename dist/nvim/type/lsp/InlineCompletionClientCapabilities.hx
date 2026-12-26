package nvim.type.lsp;

/**
	Client capabilities specific to inline completions.
	
**/
@:structInit class InlineCompletionClientCapabilities {
	/**
		
		Whether implementation supports dynamic registration for inline completion providers.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

}