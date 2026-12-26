package nvim.type.lsp;

/**
	Completion client capabilities
**/
@:structInit class CompletionClientCapabilities {
	/**
		
		The client supports the following `CompletionItem` specific
		capabilities.
	**/
	@:optional
	extern public var completionItem : Null<nvim.type.lsp.ClientCompletionItemOptions>;

	@:optional
	extern public var completionItemKind : Null<nvim.type.lsp.ClientCompletionItemOptionsKind>;

	/**
		
		The client supports the following `CompletionList` specific
		capabilities.
		
	**/
	@:optional
	extern public var completionList : Null<nvim.type.lsp.CompletionListCapabilities>;

	/**
		
		The client supports to send additional context information for a
		`textDocument/completion` request.
	**/
	@:optional
	extern public var contextSupport : Null<Bool>;

	/**
		
		Whether completion supports dynamic registration.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		Defines how the client handles whitespace and indentation
		when accepting a completion item that uses multi line
		text in either `insertText` or `textEdit`.
		
	**/
	@:optional
	extern public var insertTextMode : Null<nvim.type.lsp.InsertTextMode>;

}