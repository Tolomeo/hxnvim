package nvim.type.lsp;

/**
	A workspace diagnostic report.
	
**/
@:structInit class WorkspaceDiagnosticReport {
	extern public var items : lua.Table<Int, nvim.type.lsp.WorkspaceDocumentDiagnosticReport>;

}