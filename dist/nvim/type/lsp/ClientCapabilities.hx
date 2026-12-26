package nvim.type.lsp;

/**
	Defines the capabilities provided by the client.
**/
@:structInit class ClientCapabilities {
	/**
		
		Experimental client capabilities.
	**/
	@:optional
	extern public var experimental : Null<nvim.type.lsp.LSPAny>;

	/**
		
		General client capabilities.
		
	**/
	@:optional
	extern public var general : Null<nvim.type.lsp.GeneralClientCapabilities>;

	/**
		
		Capabilities specific to the notebook document support.
		
	**/
	@:optional
	extern public var notebookDocument : Null<nvim.type.lsp.NotebookDocumentClientCapabilities>;

	/**
		
		Text document specific client capabilities.
	**/
	@:optional
	extern public var textDocument : Null<nvim.type.lsp.TextDocumentClientCapabilities>;

	/**
		
		Window specific client capabilities.
	**/
	@:optional
	extern public var window : Null<nvim.type.lsp.WindowClientCapabilities>;

	/**
		
		Workspace specific client capabilities.
	**/
	@:optional
	extern public var workspace : Null<nvim.type.lsp.WorkspaceClientCapabilities>;

}