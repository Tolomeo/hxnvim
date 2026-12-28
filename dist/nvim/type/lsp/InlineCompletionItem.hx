package nvim.type.lsp;

/**
	An inline completion item represents a text snippet that is proposed inline to complete text that is being typed.
	
**/
@:structInit class InlineCompletionItem {
	/**
		
		An optional {@link Command} that is executed *after* inserting this completion.
	**/
	extern public var command : Null<nvim.type.lsp.Command>;

	/**
		
		A text that is used to decide if this inline completion should be shown. When `falsy` the {@link InlineCompletionItem.insertText} is used.
	**/
	extern public var filterText : Null<String>;

	/**
		
		The text to replace the range with. Must be set.
	**/
	extern public var insertText : haxe.extern.EitherType<String, nvim.type.lsp.StringValue>;

	/**
		
		The range to replace. Must begin and end on the same line.
	**/
	extern public var range : Null<nvim.type.lsp.Range>;

}