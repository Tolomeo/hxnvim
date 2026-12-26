package nvim.type.lsp;

/**
	The parameters of a {@link WorkspaceSymbolRequest}.
**/
@:structInit class WorkspaceSymbolParams {
	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	@:optional
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		A query string to filter symbols by. Clients may send an empty
		string here to request all symbols.
		
		The `query`-parameter should be interpreted in a *relaxed way* as editors
		will apply their own highlighting and scoring on the results. A good rule
		of thumb is to match case-insensitive and to simply check that the
		characters of *query* appear in their order in a candidate symbol.
		Servers shouldn't use prefix, substring, or similar strict matching.
	**/
	extern public var query : String;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}