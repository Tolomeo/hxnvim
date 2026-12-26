package nvim.type.lsp;

/**
	 TODO(mariasolos): Remove this declaration once we figure out a better way to handle
	 literal/anonymous types (see https://github.com/neovim/neovim/pull/27542/files#r1495259331).
	 @nodoc
**/
@:structInit class ItemDefaults {
	extern public var data : Any;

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
	extern public var editRange : Null<haxe.extern.EitherType<nvim.type.lsp.Range, { var insert : nvim.type.lsp.Range; var replace : nvim.type.lsp.Range; }>>;

	/**
		Defines whether the insert text in a completion item should be interpreted as
		plain text or a snippet.
	**/
	@:optional
	extern public var insertTextFormat : Null<nvim.type.lsp.InsertTextFormat>;

	/**
		How whitespace and indentation is handled during completion
		item insertion.
		
	**/
	@:optional
	extern public var insertTextMode : Null<nvim.type.lsp.InsertTextMode>;

}