package nvim.type.lsp;

@:structInit class RenameClientCapabilities {
	/**
		
		Whether rename supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the client honors the change annotations in
		text edits and resource operations returned via the
		rename request's workspace edit by for example presenting
		the workspace edit in the user interface and asking
		for confirmation.
		
	**/
	@:optional
	extern public var honorsChangeAnnotations : Null<Bool>;

	/**
		
		Client supports testing for validity of rename operations
		before execution.
		
	**/
	@:optional
	extern public var prepareSupport : Null<Bool>;

	/**
		
		Client supports the default behavior result.
		
		The value indicates the default behavior used by the
		client.
		
	**/
	@:optional
	extern public var prepareSupportDefaultBehavior : Null<nvim.type.lsp.PrepareSupportDefaultBehavior>;

}