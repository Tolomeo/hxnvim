package nvim.type.lsp;

/**
	Capabilities specific to the notebook document support.
	
**/
@:structInit class NotebookDocumentClientCapabilities {
	/**
		
		Capabilities specific to notebook document synchronization
		
	**/
	extern public var synchronization : nvim.type.lsp.NotebookDocumentSyncClientCapabilities;

}