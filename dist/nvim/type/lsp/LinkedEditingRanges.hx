package nvim.type.lsp;

/**
	The result of a linked editing range request.
	
**/
@:structInit class LinkedEditingRanges {
	/**
		
		A list of ranges that can be edited together. The ranges must have
		identical length and contain identical text content. The ranges cannot overlap.
	**/
	extern public var ranges : lua.Table<Int, nvim.type.lsp.Range>;

	/**
		
		An optional word pattern (regular expression) that describes valid contents for
		the given ranges. If no pattern is provided, the client configuration's word
		pattern will be used.
	**/
	@:optional
	extern public var wordPattern : Null<String>;

}