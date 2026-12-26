package nvim.type.vim.lsp.codelens.get;

@:structInit class Result {
	extern public var client_id : Int;

	/**
		A code lens represents a {@link Command command} that should be shown along with
		source text, like the number of references, a way to run tests, etc.
		
		A code lens is _unresolved_ when no command is associated to it. For performance
		reasons the creation of a code lens and resolving should be done in two stages.
	**/
	extern public var lens : nvim.type.lsp.CodeLens;

}