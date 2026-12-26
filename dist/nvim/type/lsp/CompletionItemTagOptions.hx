package nvim.type.lsp;

@:structInit class CompletionItemTagOptions {
	/**
		
		The tags supported by the client.
	**/
	extern public var valueSet : lua.Table<Int, nvim.type.lsp.CompletionItemTag>;

}