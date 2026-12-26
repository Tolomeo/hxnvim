package nvim.type.vim.lsp.inlay_hint.get;

/**
	 Optional filters |kwargs|:
**/
@:structInit class Filter {
	/**
		 @inlinedoc
	**/
	@:optional
	extern public var bufnr : Null<Int>;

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
	@:optional
	extern public var range : Null<nvim.type.lsp.Range>;

}