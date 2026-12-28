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
	extern public var applyEdit : Null<Bool>;

	/**
		
		Capabilities specific to the code lens requests scoped to the
		workspace.
		
	**/
	extern public var codeLens : Null<nvim.type.lsp.CodeLensWorkspaceClientCapabilities>;

	/**
		
		The client supports `workspace/configuration` requests.
		
	**/
	extern public var configuration : Null<Bool>;

	/**
		
		Capabilities specific to the diagnostic requests scoped to the
		workspace.
		
	**/
	extern public var diagnostics : Null<nvim.type.lsp.DiagnosticWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/didChangeConfiguration` notification.
	**/
	extern public var didChangeConfiguration : Null<nvim.type.lsp.DidChangeConfigurationClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/didChangeWatchedFiles` notification.
	**/
	extern public var didChangeWatchedFiles : Null<nvim.type.lsp.DidChangeWatchedFilesClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/executeCommand` request.
	**/
	extern public var executeCommand : Null<nvim.type.lsp.ExecuteCommandClientCapabilities>;

	/**
		
		The client has support for file notifications/requests for user operations on files.
		
		Since 3.16.0
	**/
	extern public var fileOperations : Null<nvim.type.lsp.FileOperationClientCapabilities>;

	/**
		
		Capabilities specific to the folding range requests scoped to the workspace.
		
	**/
	extern public var foldingRange : Null<nvim.type.lsp.FoldingRangeWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the inlay hint requests scoped to the
		workspace.
		
	**/
	extern public var inlayHint : Null<nvim.type.lsp.InlayHintWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the inline values requests scoped to the
		workspace.
		
	**/
	extern public var inlineValue : Null<nvim.type.lsp.InlineValueWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the semantic token requests scoped to the
		workspace.
		
	**/
	extern public var semanticTokens : Null<nvim.type.lsp.SemanticTokensWorkspaceClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/symbol` request.
	**/
	extern public var symbol : Null<nvim.type.lsp.WorkspaceSymbolClientCapabilities>;

	/**
		
		Capabilities specific to the `workspace/textDocumentContent` request.
		
	**/
	extern public var textDocumentContent : Null<nvim.type.lsp.TextDocumentContentClientCapabilities>;

	/**
		
		Capabilities specific to `WorkspaceEdit`s.
	**/
	extern public var workspaceEdit : Null<nvim.type.lsp.WorkspaceEditClientCapabilities>;

	/**
		
		The client has support for workspace folders.
		
	**/
	extern public var workspaceFolders : Null<Bool>;

}