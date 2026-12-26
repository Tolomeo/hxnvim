package nvim.type.lsp;

@:structInit class CodeActionTagOptions {
	/**
		
		The tags supported by the client.
	**/
	extern public var valueSet : lua.Table<Int, nvim.type.lsp.CodeActionTag>;

}