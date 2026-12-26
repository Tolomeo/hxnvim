package nvim.type.lsp;

@:structInit class ClientCodeActionKindOptions {
	/**
		
		The code action kind values the client supports. When this
		property exists the client also guarantees that it will
		handle values outside its set gracefully and falls back
		to a default value when unknown.
	**/
	extern public var valueSet : lua.Table<Int, nvim.type.lsp.CodeActionKind>;

}