package nvim.type.lsp;

/**
	The publish diagnostic notification's parameters.
**/
@:structInit class PublishDiagnosticsParams {
	/**
		
		An array of diagnostic information items.
	**/
	extern public var diagnostics : lua.Table<Int, nvim.type.lsp.Diagnostic>;

	/**
		
		The URI for which diagnostic information is reported.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

	/**
		
		Optional the version number of the document the diagnostics are published for.
		
	**/
	@:optional
	extern public var version : Null<Int>;

}