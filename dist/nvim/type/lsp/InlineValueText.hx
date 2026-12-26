package nvim.type.lsp;

/**
	Provide inline value as text.
	
**/
@:structInit class InlineValueText {
	/**
		
		The document range for which the inline value applies.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The text of the inline value.
	**/
	extern public var text : String;

}