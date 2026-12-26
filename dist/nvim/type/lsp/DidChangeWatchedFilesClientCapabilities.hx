package nvim.type.lsp;

@:structInit class DidChangeWatchedFilesClientCapabilities {
	/**
		
		Did change watched files notification supports dynamic registration. Please note
		that the current protocol doesn't support static configuration for file changes
		from the server side.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the client has support for {@link  RelativePattern relative pattern}
		or not.
		
	**/
	@:optional
	extern public var relativePatternSupport : Null<Bool>;

}