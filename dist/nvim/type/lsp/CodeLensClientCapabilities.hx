package nvim.type.lsp;

/**
	The client capabilities  of a {@link CodeLensRequest}.
**/
@:structInit class CodeLensClientCapabilities {
	/**
		
		Whether code lens supports dynamic registration.
	**/
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Whether the client supports resolving additional code lens
		properties via a separate `codeLens/resolve` request.
		
	**/
	extern public var resolveSupport : Null<nvim.type.lsp.ClientCodeLensResolveOptions>;

}