package nvim.type.lsp;

/**
	A range in a text document expressed as (zero-based) start and end positions.
	
	If you want to specify a range that contains a line including the line ending
	character(s) then use an end position denoting the start of the next line.
	For example:
	```ts
	{
	    start: { line: 5, character: 23 }
	    end : { line 6, character : 0 }
	}
	```
**/
@:structInit class Range {
	/**
		
		The range's end position.
	**/
	extern public var end : nvim.type.lsp.Position;

	/**
		
		The range's start position.
	**/
	extern public var start : nvim.type.lsp.Position;

}