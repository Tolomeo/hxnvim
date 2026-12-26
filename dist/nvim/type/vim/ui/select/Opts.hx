package nvim.type.vim.ui.select;

@:structInit class Opts {
	/**
		
		 Decides how to format items when displayed in the picker.
		 (default: `tostring`)
	**/
	@:optional
	extern public var format_item : Null<(item:Any) -> String>;

	/**
		
		 Arbitrary hint string indicating the item shape. The picker may wish to use this to infer the
		 structure or semantics of `items`, or the context in which select() was called.
	**/
	@:optional
	extern public var kind : Null<String>;

	/**
		
		 Decides how to preview an item by preparing a scratch buffer with the item details (including text, highlighting, etc.).
		 When the picker decides to "preview" an item, it should call this function.
		 Must return a table with these keys:
		     - {buf}? (`integer`) Buffer containing the previewed item details, or nil if no preview should be shown.
		     - {pos}? (`[integer, integer]`) Specifies the (1,0)-indexed cursor position in the preview buffer. If nil, should be treated as `{ 1, 0 }`.
		     - {pos_end}? (`[integer, integer]`) Specifies the (1,0)-indexed (end-exclusive) end position of the preview range. If nil, no range is intended for a preview.
	**/
	@:optional
	extern public var preview_item : Null<(item:Any) -> { @:optional
	var buf : Null<Int>; @:optional
	var pos : Null<lua.Table.AnyTable>; @:optional
	var pos_end : Null<lua.Table.AnyTable>; }>;

	/**
		
		 Prompt text.
		 (default: `"Select one of:"`)
	**/
	@:optional
	extern public var prompt : Null<String>;

}