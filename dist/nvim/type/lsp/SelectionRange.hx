package nvim.type.lsp;

/**
	A selection range represents a part of a selection hierarchy. A selection range
	may have a parent selection range that contains it.
**/
@:structInit class SelectionRange {
	/**
		
		The parent selection range containing this range. Therefore `parent.range` must contain `this.range`.
	**/
	@:optional
	extern public var parent : Null<nvim.type.lsp.SelectionRange>;

	/**
		
		The {@link Range range} of this selection range.
	**/
	extern public var range : nvim.type.lsp.Range;

}