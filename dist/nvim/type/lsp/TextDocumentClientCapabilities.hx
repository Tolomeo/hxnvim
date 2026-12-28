package nvim.type.lsp;

/**
	Text document specific client capabilities.
**/
@:structInit class TextDocumentClientCapabilities {
	/**
		
		Capabilities specific to the various call hierarchy requests.
		
	**/
	extern public var callHierarchy : Null<nvim.type.lsp.CallHierarchyClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/codeAction` request.
	**/
	extern public var codeAction : Null<nvim.type.lsp.CodeActionClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/codeLens` request.
	**/
	extern public var codeLens : Null<nvim.type.lsp.CodeLensClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/documentColor` and the
		`textDocument/colorPresentation` request.
		
	**/
	extern public var colorProvider : Null<nvim.type.lsp.DocumentColorClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/completion` request.
	**/
	extern public var completion : Null<nvim.type.lsp.CompletionClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/declaration` request.
		
	**/
	extern public var declaration : Null<nvim.type.lsp.DeclarationClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/definition` request.
	**/
	extern public var definition : Null<nvim.type.lsp.DefinitionClientCapabilities>;

	/**
		
		Capabilities specific to the diagnostic pull model.
		
	**/
	extern public var diagnostic : Null<nvim.type.lsp.DiagnosticClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/documentHighlight` request.
	**/
	extern public var documentHighlight : Null<nvim.type.lsp.DocumentHighlightClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/documentLink` request.
	**/
	extern public var documentLink : Null<nvim.type.lsp.DocumentLinkClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/documentSymbol` request.
	**/
	extern public var documentSymbol : Null<nvim.type.lsp.DocumentSymbolClientCapabilities>;

	/**
		
		Defines which filters the client supports.
		
	**/
	extern public var filters : Null<nvim.type.lsp.TextDocumentFilterClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/foldingRange` request.
		
	**/
	extern public var foldingRange : Null<nvim.type.lsp.FoldingRangeClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/formatting` request.
	**/
	extern public var formatting : Null<nvim.type.lsp.DocumentFormattingClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/hover` request.
	**/
	extern public var hover : Null<nvim.type.lsp.HoverClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/implementation` request.
		
	**/
	extern public var implementation : Null<nvim.type.lsp.ImplementationClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/inlayHint` request.
		
	**/
	extern public var inlayHint : Null<nvim.type.lsp.InlayHintClientCapabilities>;

	/**
		
		Client capabilities specific to inline completions.
		
	**/
	extern public var inlineCompletion : Null<nvim.type.lsp.InlineCompletionClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/inlineValue` request.
		
	**/
	extern public var inlineValue : Null<nvim.type.lsp.InlineValueClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/linkedEditingRange` request.
		
	**/
	extern public var linkedEditingRange : Null<nvim.type.lsp.LinkedEditingRangeClientCapabilities>;

	/**
		
		Client capabilities specific to the `textDocument/moniker` request.
		
	**/
	extern public var moniker : Null<nvim.type.lsp.MonikerClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/onTypeFormatting` request.
	**/
	extern public var onTypeFormatting : Null<nvim.type.lsp.DocumentOnTypeFormattingClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/publishDiagnostics` notification.
	**/
	extern public var publishDiagnostics : Null<nvim.type.lsp.PublishDiagnosticsClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/rangeFormatting` request.
	**/
	extern public var rangeFormatting : Null<nvim.type.lsp.DocumentRangeFormattingClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/references` request.
	**/
	extern public var references : Null<nvim.type.lsp.ReferenceClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/rename` request.
	**/
	extern public var rename : Null<nvim.type.lsp.RenameClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/selectionRange` request.
		
	**/
	extern public var selectionRange : Null<nvim.type.lsp.SelectionRangeClientCapabilities>;

	/**
		
		Capabilities specific to the various semantic token request.
		
	**/
	extern public var semanticTokens : Null<nvim.type.lsp.SemanticTokensClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/signatureHelp` request.
	**/
	extern public var signatureHelp : Null<nvim.type.lsp.SignatureHelpClientCapabilities>;

	/**
		
		Defines which synchronization capabilities the client supports.
	**/
	extern public var synchronization : Null<nvim.type.lsp.TextDocumentSyncClientCapabilities>;

	/**
		
		Capabilities specific to the `textDocument/typeDefinition` request.
		
	**/
	extern public var typeDefinition : Null<nvim.type.lsp.TypeDefinitionClientCapabilities>;

	/**
		
		Capabilities specific to the various type hierarchy requests.
		
	**/
	extern public var typeHierarchy : Null<nvim.type.lsp.TypeHierarchyClientCapabilities>;

}