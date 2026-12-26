package nvim.type.lsp;

/**
	Workspace specific client capabilities.
**/
@:structInit class WorkspaceClientCapabilities {
	/**
		
		The client supports applying batch edits
		to the workspace by supporting the request
		'workspace/applyEdit'
	**/
	@:optional
	extern public var applyEdit : Null<Bool>;

	/**
		
		Capabilities specific to the code lens requests scoped to the
		workspace.
		
	**/
	@:optional
	extern public var codeLens : Null<nvim.type.lsp.CodeLensWorkspaceClientCapabilities>;

	/**
		
		The client supports `workspace/configuration` requests.
		
	**/
	@:optional
	extern public var configuration : Null<Bool>;

	/**
		
		Capabilities specific to the diagnostic requests scoped to the
		workspace.
		
	**/
	@:optional
	extern public var diagnostics : Null<nvim.type.lsp.DiagnosticWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/didChangeConfiguration` notification.
	**/
	@:optional
	extern public var didChangeConfiguration : Null<nvim.type.lsp.DidChangeConfigurationClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/didChangeWatchedFiles` notification.
	**/
	@:optional
	extern public var didChangeWatchedFiles : Null<nvim.type.lsp.DidChangeWatchedFilesClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/executeCommand` request.
	**/
	@:optional
	extern public var executeCommand : Null<nvim.type.lsp.ExecuteCommandClientCapabilities>;

	/**
		
		The client has support for file notifications/requests for user operations on files.
		
		Since 3.16.0
	**/
	@:optional
	extern public var fileOperations : Null<nvim.type.lsp.FileOperationClientCapabilities>;

	/**
		
		Capabilities specific to the folding range requests scoped to the workspace.
		
	**/
	@:optional
	extern public var foldingRange : Null<nvim.type.lsp.FoldingRangeWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the inlay hint requests scoped to the
		workspace.
		
	**/
	@:optional
	extern public var inlayHint : Null<nvim.type.lsp.InlayHintWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the inline values requests scoped to the
		workspace.
		
	**/
	@:optional
	extern public var inlineValue : Null<nvim.type.lsp.InlineValueWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the semantic token requests scoped to the
		workspace.
		
	**/
	@:optional
	extern public var semanticTokens : Null<nvim.type.lsp.SemanticTokensWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/symbol` request.
	**/
	@:optional
	extern public var symbol : Null<nvim.type.lsp.WorkspaceSymbolClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/textDocumentContent` request.
		
	**/
	@:optional
	extern public var textDocumentContent : Null<nvim.type.lsp.TextDocumentContentClientCapabilities>;

	/**
		
		Capabilities specific to `WorkspaceEdit`s.
	**/
	@:optional
	extern public var workspaceEdit : Null<nvim.type.lsp.WorkspaceEditClientCapabilities>;

	/**
		
		The client has support for workspace folders.
		
	**/
	@:optional
	extern public var workspaceFolders : Null<Bool>;

}