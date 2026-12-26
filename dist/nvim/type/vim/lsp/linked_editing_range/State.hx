package nvim.type.vim.lsp.linked_editing_range;

@:structInit class State {
	/**
		namespace for range extmarks
	**/
	extern public var namespace : Int;

	/**
		The index of the range that the cursor is on.
	**/
	@:optional
	extern public var range_index : Null<Int>;

	/**
		An optional word pattern (regular expression) that describes valid contents for the given ranges.
	**/
	extern public var word_pattern : String;

}