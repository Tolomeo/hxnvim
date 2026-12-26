package nvim.type.lsp;

@:structInit class InlineValueContext {
	/**
		
		The stack frame (as a DAP Id) where the execution has stopped.
	**/
	extern public var frameId : Int;

	/**
		
		The document range where execution has stopped.
		Typically the end position of the range denotes the line where the inline values are shown.
	**/
	extern public var stoppedLocation : nvim.type.lsp.Range;

}