package nvim.type.lsp;

/**
	A full diagnostic report with a set of related documents.
	
**/
@:structInit class RelatedFullDocumentDiagnosticReport {
	/**
		
		The actual items.
	**/
	extern public var items : lua.Table<Int, nvim.type.lsp.Diagnostic>;

	/**
		
		A full document diagnostic report.
	**/
	extern public var kind : String;

	/**
		
		Diagnostics of related documents. This information is useful
		in programming languages where code in a file A can generate
		diagnostics in a file B which A depends on. An example of
		such a language is C/C++ where marco definitions in a file
		a.cpp and result in errors in a header file b.hpp.
		
	**/
	@:optional
	extern public var relatedDocuments : Null<lua.Table<nvim.type.lsp.DocumentUri, haxe.extern.EitherType<nvim.type.lsp.FullDocumentDiagnosticReport, nvim.type.lsp.UnchangedDocumentDiagnosticReport>>>;

	/**
		
		An optional result id. If provided it will
		be sent on the next diagnostic request for the
		same document.
	**/
	@:optional
	extern public var resultId : Null<String>;

}