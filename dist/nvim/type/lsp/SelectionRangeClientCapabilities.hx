package nvim.type.lsp;

@:structInit class SelectionRangeClientCapabilities {
	/**
		
		Whether implementation supports dynamic registration for selection range providers. If this is set to `true`
		the client supports the new `SelectionRangeRegistrationOptions` return value for the corresponding server
		capability as well.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

}