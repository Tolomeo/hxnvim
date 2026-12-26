package nvim.type.lsp;

/**
	A special text edit to provide an insert and a replace operation.
	
**/
@:structInit class InsertReplaceEdit {
	/**
		
		The range if the insert is requested
	**/
	extern public var insert : nvim.type.lsp.Range;

	/**
		
		The string to be inserted.
	**/
	extern public var newText : String;

	/**
		
		The range if the replace is requested.
	**/
	extern public var replace : nvim.type.lsp.Range;

}