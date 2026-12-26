package nvim.type.lsp;

/**
	Edit range variant that includes ranges for insert and replace operations.
	
**/
@:structInit class EditRangeWithInsertReplace {
	extern public var insert : nvim.type.lsp.Range;

	extern public var replace : nvim.type.lsp.Range;

}