package nvim.type.lsp;

/**
	Provides information about the context in which an inline completion was requested.
	
**/
@:structInit class InlineCompletionContext {
	/**
		
		Provides information about the currently selected item in the autocomplete widget if it is visible.
	**/
	@:optional
	extern public var selectedCompletionInfo : Null<nvim.type.lsp.SelectedCompletionInfo>;

	/**
		
		Describes how the inline completion was triggered.
	**/
	extern public var triggerKind : nvim.type.lsp.InlineCompletionTriggerKind;

}