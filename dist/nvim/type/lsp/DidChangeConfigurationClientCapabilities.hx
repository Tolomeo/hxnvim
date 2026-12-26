package nvim.type.lsp;

@:structInit class DidChangeConfigurationClientCapabilities {
	/**
		
		Did change configuration notification supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

}