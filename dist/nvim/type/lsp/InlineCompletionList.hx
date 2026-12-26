package nvim.type.lsp;

/**
	Represents a collection of {@link InlineCompletionItem inline completion items} to be presented in the editor.
	
**/
@:structInit class InlineCompletionList {
	/**
		
		The inline completion items
	**/
	extern public var items : lua.Table<Int, nvim.type.lsp.InlineCompletionItem>;

}