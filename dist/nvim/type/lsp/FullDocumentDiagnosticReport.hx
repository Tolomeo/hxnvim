package nvim.type.lsp;

/**
	A diagnostic report with a full set of problems.
	
**/
@:structInit class FullDocumentDiagnosticReport {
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

}