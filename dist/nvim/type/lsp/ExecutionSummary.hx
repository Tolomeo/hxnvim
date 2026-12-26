package nvim.type.lsp;

@:structInit class ExecutionSummary {
	/**
		
		A strict monotonically increasing value
		indicating the execution order of a cell
		inside a notebook.
	**/
	extern public var executionOrder : nvim.type.Uinteger;

	/**
		
		Whether the execution was successful or
		not if known by the client.
	**/
	@:optional
	extern public var success : Null<Bool>;

}