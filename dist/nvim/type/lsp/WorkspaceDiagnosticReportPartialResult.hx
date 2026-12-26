package nvim.type.lsp;

/**
	A partial result for a workspace diagnostic report.
	
**/
@:structInit class WorkspaceDiagnosticReportPartialResult {
	extern public var items : lua.Table<Int, nvim.type.lsp.WorkspaceDocumentDiagnosticReport>;

}