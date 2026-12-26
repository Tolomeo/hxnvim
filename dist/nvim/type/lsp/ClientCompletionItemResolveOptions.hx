package nvim.type.lsp;

@:structInit class ClientCompletionItemResolveOptions {
	/**
		
		The properties that a client can resolve lazily.
	**/
	extern public var properties : lua.Table<Int, String>;

}