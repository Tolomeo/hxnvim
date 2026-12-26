package nvim.type.lsp;

@:structInit class SemanticTokensClientCapabilities {
	/**
		
		Whether the client uses semantic tokens to augment existing
		syntax tokens. If set to `true` client side created syntax
		tokens and semantic tokens are both used for colorization. If
		set to `false` the client only uses the returned semantic tokens
		for colorization.
		
		If the value is `undefined` then the client behavior is not
		specified.
		
	**/
	@:optional
	extern public var augmentsSyntaxTokens : Null<Bool>;

	/**
		
		Whether implementation supports dynamic registration. If this is set to `true`
		the client supports the new `(TextDocumentRegistrationOptions & StaticRegistrationOptions)`
		return value for the corresponding server capability as well.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The token formats the clients supports.
	**/
	extern public var formats : lua.Table<Int, nvim.type.lsp.TokenFormat>;

	/**
		
		Whether the client supports tokens that can span multiple lines.
	**/
	@:optional
	extern public var multilineTokenSupport : Null<Bool>;

	/**
		
		Whether the client supports tokens that can overlap each other.
	**/
	@:optional
	extern public var overlappingTokenSupport : Null<Bool>;

	/**
		
		Which requests the client supports and might send to the server
		depending on the server's capability. Please note that clients might not
		show semantic tokens or degrade some of the user experience if a range
		or full request is advertised by the client but not provided by the
		server. If for example the client capability `requests.full` and
		`request.range` are both set to true but the server only provides a
		range provider the client might not render a minimap correctly or might
		even decide to not show any semantic tokens at all.
	**/
	extern public var requests : nvim.type.lsp.ClientSemanticTokensRequestOptions;

	/**
		
		Whether the client allows the server to actively cancel a
		semantic token request, e.g. supports returning
		LSPErrorCodes.ServerCancelled. If a server does the client
		needs to retrigger the request.
		
	**/
	@:optional
	extern public var serverCancelSupport : Null<Bool>;

	/**
		
		The token modifiers that the client supports.
	**/
	extern public var tokenModifiers : lua.Table<Int, String>;

	/**
		
		The token types that the client supports.
	**/
	extern public var tokenTypes : lua.Table<Int, String>;

}