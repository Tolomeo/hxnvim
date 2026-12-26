package nvim.type.lsp;

/**
	Defines the capabilities provided by a language
	server.
**/
@:structInit class ServerCapabilities {
	/**
		
		The server provides call hierarchy support.
		
	**/
	@:optional
	extern public var callHierarchyProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.CallHierarchyOptions, nvim.type.lsp.CallHierarchyRegistrationOptions>>>;

	/**
		
		The server provides code actions. CodeActionOptions may only be
		specified if the client states that it supports
		`codeActionLiteralSupport` in its initial `initialize` request.
	**/
	@:optional
	extern public var codeActionProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.CodeActionOptions>>;

	/**
		
		The server provides code lens.
	**/
	@:optional
	extern public var codeLensProvider : Null<nvim.type.lsp.CodeLensOptions>;

	/**
		
		The server provides color provider support.
	**/
	@:optional
	extern public var colorProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.DocumentColorOptions, nvim.type.lsp.DocumentColorRegistrationOptions>>>;

	/**
		
		The server provides completion support.
	**/
	@:optional
	extern public var completionProvider : Null<nvim.type.lsp.CompletionOptions>;

	/**
		
		The server provides Goto Declaration support.
	**/
	@:optional
	extern public var declarationProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.DeclarationOptions, nvim.type.lsp.DeclarationRegistrationOptions>>>;

	/**
		
		The server provides goto definition support.
	**/
	@:optional
	extern public var definitionProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.DefinitionOptions>>;

	/**
		
		The server has support for pull model diagnostics.
		
	**/
	@:optional
	extern public var diagnosticProvider : Null<haxe.extern.EitherType<nvim.type.lsp.DiagnosticOptions, nvim.type.lsp.DiagnosticRegistrationOptions>>;

	/**
		
		The server provides document formatting.
	**/
	@:optional
	extern public var documentFormattingProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.DocumentFormattingOptions>>;

	/**
		
		The server provides document highlight support.
	**/
	@:optional
	extern public var documentHighlightProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.DocumentHighlightOptions>>;

	/**
		
		The server provides document link support.
	**/
	@:optional
	extern public var documentLinkProvider : Null<nvim.type.lsp.DocumentLinkOptions>;

	/**
		
		The server provides document formatting on typing.
	**/
	@:optional
	extern public var documentOnTypeFormattingProvider : Null<nvim.type.lsp.DocumentOnTypeFormattingOptions>;

	/**
		
		The server provides document range formatting.
	**/
	@:optional
	extern public var documentRangeFormattingProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.DocumentRangeFormattingOptions>>;

	/**
		
		The server provides document symbol support.
	**/
	@:optional
	extern public var documentSymbolProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.DocumentSymbolOptions>>;

	/**
		
		The server provides execute command support.
	**/
	@:optional
	extern public var executeCommandProvider : Null<nvim.type.lsp.ExecuteCommandOptions>;

	/**
		
		Experimental server capabilities.
	**/
	@:optional
	extern public var experimental : Null<nvim.type.lsp.LSPAny>;

	/**
		
		The server provides folding provider support.
	**/
	@:optional
	extern public var foldingRangeProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.FoldingRangeOptions, nvim.type.lsp.FoldingRangeRegistrationOptions>>>;

	/**
		
		The server provides hover support.
	**/
	@:optional
	extern public var hoverProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.HoverOptions>>;

	/**
		
		The server provides Goto Implementation support.
	**/
	@:optional
	extern public var implementationProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.ImplementationOptions, nvim.type.lsp.ImplementationRegistrationOptions>>>;

	/**
		
		The server provides inlay hints.
		
	**/
	@:optional
	extern public var inlayHintProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.InlayHintOptions, nvim.type.lsp.InlayHintRegistrationOptions>>>;

	/**
		
		Inline completion options used during static registration.
		
	**/
	@:optional
	extern public var inlineCompletionProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.InlineCompletionOptions>>;

	/**
		
		The server provides inline values.
		
	**/
	@:optional
	extern public var inlineValueProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.InlineValueOptions, nvim.type.lsp.InlineValueRegistrationOptions>>>;

	/**
		
		The server provides linked editing range support.
		
	**/
	@:optional
	extern public var linkedEditingRangeProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.LinkedEditingRangeOptions, nvim.type.lsp.LinkedEditingRangeRegistrationOptions>>>;

	/**
		
		The server provides moniker support.
		
	**/
	@:optional
	extern public var monikerProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.MonikerOptions, nvim.type.lsp.MonikerRegistrationOptions>>>;

	/**
		
		Defines how notebook documents are synced.
		
	**/
	@:optional
	extern public var notebookDocumentSync : Null<haxe.extern.EitherType<nvim.type.lsp.NotebookDocumentSyncOptions, nvim.type.lsp.NotebookDocumentSyncRegistrationOptions>>;

	/**
		
		The position encoding the server picked from the encodings offered
		by the client via the client capability `general.positionEncodings`.
		
		If the client didn't provide any position encodings the only valid
		value that a server can return is 'utf-16'.
		
		If omitted it defaults to 'utf-16'.
		
	**/
	@:optional
	extern public var positionEncoding : Null<nvim.type.lsp.PositionEncodingKind>;

	/**
		
		The server provides find references support.
	**/
	@:optional
	extern public var referencesProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.ReferenceOptions>>;

	/**
		
		The server provides rename support. RenameOptions may only be
		specified if the client states that it supports
		`prepareSupport` in its initial `initialize` request.
	**/
	@:optional
	extern public var renameProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.RenameOptions>>;

	/**
		
		The server provides selection range support.
	**/
	@:optional
	extern public var selectionRangeProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.SelectionRangeOptions, nvim.type.lsp.SelectionRangeRegistrationOptions>>>;

	/**
		
		The server provides semantic tokens support.
		
	**/
	@:optional
	extern public var semanticTokensProvider : Null<haxe.extern.EitherType<nvim.type.lsp.SemanticTokensOptions, nvim.type.lsp.SemanticTokensRegistrationOptions>>;

	/**
		
		The server provides signature help support.
	**/
	@:optional
	extern public var signatureHelpProvider : Null<nvim.type.lsp.SignatureHelpOptions>;

	/**
		
		Defines how text documents are synced. Is either a detailed structure
		defining each notification or for backwards compatibility the
		TextDocumentSyncKind number.
	**/
	@:optional
	extern public var textDocumentSync : Null<haxe.extern.EitherType<nvim.type.lsp.TextDocumentSyncKind, nvim.type.lsp.TextDocumentSyncOptions>>;

	/**
		
		The server provides Goto Type Definition support.
	**/
	@:optional
	extern public var typeDefinitionProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.TypeDefinitionOptions, nvim.type.lsp.TypeDefinitionRegistrationOptions>>>;

	/**
		
		The server provides type hierarchy support.
		
	**/
	@:optional
	extern public var typeHierarchyProvider : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<nvim.type.lsp.TypeHierarchyOptions, nvim.type.lsp.TypeHierarchyRegistrationOptions>>>;

	/**
		
		Workspace specific server capabilities.
	**/
	@:optional
	extern public var workspace : Null<nvim.type.lsp.WorkspaceOptions>;

	/**
		
		The server provides workspace symbol support.
	**/
	@:optional
	extern public var workspaceSymbolProvider : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.WorkspaceSymbolOptions>>;

}