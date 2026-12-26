package nvim.type.lsp;

/**
	A code lens represents a {@link Command command} that should be shown along with
	source text, like the number of references, a way to run tests, etc.
	
	A code lens is _unresolved_ when no command is associated to it. For performance
	reasons the creation of a code lens and resolving should be done in two stages.
**/
@:structInit class CodeLens {
	/**
		
		The command this code lens represents.
	**/
	@:optional
	extern public var command : Null<nvim.type.lsp.Command>;

	/**
		
		A data entry field that is preserved on a code lens item between
		a {@link CodeLensRequest} and a {@link CodeLensResolveRequest}
	**/
	@:optional
	extern public var data : Null<nvim.type.lsp.LSPAny>;

	/**
		
		The range in which this code lens is valid. Should only span a single line.
	**/
	extern public var range : nvim.type.lsp.Range;

}