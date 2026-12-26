package nvim.type.lsp;

/**
	Client capabilities specific to inline values.
	
**/
@:structInit class InlineValueClientCapabilities {
	/**
		
		Whether implementation supports dynamic registration for inline value providers.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

}