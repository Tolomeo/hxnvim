package nvim.type.lsp;

@:structInit class DocumentColorClientCapabilities {
	/**
		
		Whether implementation supports dynamic registration. If this is set to `true`
		the client supports the new `DocumentColorRegistrationOptions` return value
		for the corresponding server capability as well.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

}