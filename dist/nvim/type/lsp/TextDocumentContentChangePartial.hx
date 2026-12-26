package nvim.type.lsp;

@:structInit class TextDocumentContentChangePartial {
	/**
		
		The range of the document that changed.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The optional length of the range that got replaced.
		
	**/
	@:optional
	extern public var rangeLength : Null<nvim.type.Uinteger>;

	/**
		
		The new text for the provided range.
	**/
	extern public var text : String;

}