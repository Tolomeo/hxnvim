package nvim.type.lsp;

/**
	A partial result for a document diagnostic report.
	
**/
@:structInit class DocumentDiagnosticReportPartialResult {
	extern public var relatedDocuments : lua.Table<nvim.type.lsp.DocumentUri, haxe.extern.EitherType<nvim.type.lsp.FullDocumentDiagnosticReport, nvim.type.lsp.UnchangedDocumentDiagnosticReport>>;

}