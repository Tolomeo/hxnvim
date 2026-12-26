package nvim.type.lsp;

/**
	The client capabilities  of a {@link CodeLensRequest}.
**/
@:structInit class CodeLensClientCapabilities {
	/**
		
		Whether code lens supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the client supports resolving additional code lens
		properties via a separate `codeLens/resolve` request.
		
	**/
	@:optional
	extern public var resolveSupport : Null<nvim.type.lsp.ClientCodeLensResolveOptions>;

}