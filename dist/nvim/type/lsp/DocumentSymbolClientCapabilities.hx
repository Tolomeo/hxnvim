package nvim.type.lsp;

/**
	Client Capabilities for a {@link DocumentSymbolRequest}.
**/
@:structInit class DocumentSymbolClientCapabilities {
	/**
		
		Whether document symbol supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client supports hierarchical document symbols.
	**/
	@:optional
	extern public var hierarchicalDocumentSymbolSupport : Null<Bool>;

	/**
		
		The client supports an additional label presented in the UI when
		registering a document symbol provider.
		
	**/
	@:optional
	extern public var labelSupport : Null<Bool>;

	/**
		
		Specific capabilities for the `SymbolKind` in the
		`textDocument/documentSymbol` request.
	**/
	@:optional
	extern public var symbolKind : Null<nvim.type.lsp.ClientSymbolKindOptions>;

	/**
		
		The client supports tags on `SymbolInformation`. Tags are supported on
		`DocumentSymbol` if `hierarchicalDocumentSymbolSupport` is set to true.
		Clients supporting tags have to handle unknown tags gracefully.
		
	**/
	@:optional
	extern public var tagSupport : Null<nvim.type.lsp.ClientSymbolTagOptions>;

}