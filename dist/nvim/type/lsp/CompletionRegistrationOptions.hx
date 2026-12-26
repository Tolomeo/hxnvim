package nvim.type.lsp;

/**
	Registration options for a {@link CompletionRequest}.
**/
@:structInit class CompletionRegistrationOptions {
	/**
		
		The list of all possible characters that commit a completion. This field can be used
		if clients don't support individual commit characters per completion item. See
		`ClientCapabilities.textDocument.completion.completionItem.commitCharactersSupport`
		
		If a server provides both `allCommitCharacters` and commit characters on an individual
		completion item the ones on the completion item win.
		
	**/
	@:optional
	extern public var allCommitCharacters : Null<lua.Table<Int, String>>;

	/**
		
		The server supports the following `CompletionItem` specific
		capabilities.
		
	**/
	@:optional
	extern public var completionItem : Null<nvim.type.lsp.ServerCompletionItemOptions>;

	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		The server provides support to resolve additional
		information for a completion item.
	**/
	@:optional
	extern public var resolveProvider : Null<Bool>;

	/**
		
		Most tools trigger completion request automatically without explicitly requesting
		it using a keyboard shortcut (e.g. Ctrl+Space). Typically they do so when the user
		starts to type an identifier. For example if the user types `c` in a JavaScript file
		code complete will automatically pop up present `console` besides others as a
		completion item. Characters that make up identifiers don't need to be listed here.
		
		If code complete should automatically be trigger on characters not being valid inside
		an identifier (for example `.` in JavaScript) list them in `triggerCharacters`.
	**/
	@:optional
	extern public var triggerCharacters : Null<lua.Table<Int, String>>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}