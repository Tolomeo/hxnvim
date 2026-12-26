package nvim.type.lsp;

/**
	A full document diagnostic report for a workspace diagnostic result.
	
**/
@:structInit class WorkspaceFullDocumentDiagnosticReport {
	/**
		
		The actual items.
	**/
	extern public var items : lua.Table<Int, nvim.type.lsp.Diagnostic>;

	/**
		
		A full document diagnostic report.
	**/
	extern public var kind : String;

	/**
		
		An optional result id. If provided it will
		be sent on the next diagnostic request for the
		same document.
	**/
	@:optional
	extern public var resultId : Null<String>;

	/**
		
		The URI for which diagnostic information is reported.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

	/**
		
		The version number for which the diagnostics are reported.
		If the document is not marked as open `null` can be provided.
	**/
	extern public var version : haxe.extern.EitherType<Int, nvim.type.lsp.Null>;

}