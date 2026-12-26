package nvim.type.lsp;

@:structInit class ClientDiagnosticsTagOptions {
	/**
		
		The tags supported by the client.
	**/
	extern public var valueSet : lua.Table<Int, nvim.type.lsp.DiagnosticTag>;

}