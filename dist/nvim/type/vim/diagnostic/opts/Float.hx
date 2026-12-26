package nvim.type.vim.diagnostic.opts;

@:structInit class Float {
	@:optional
	extern public var _update_win : Null<Int>;

	/**
		
		 Adjusts placement relative to cursor.
		 - "auto": place window based on which side of the cursor has more lines
		 - "above": place the window above the cursor unless there are not enough lines
		   to display the full window height.
		 - "below": place the window below the cursor unless there are not enough lines
		   to display the full window height.
		 (default: `'auto'`)
	**/
	@:optional
	extern public var anchor_bias : Null<String>;

	/**
		override `border`
	**/
	@:optional
	extern public var border : Null<haxe.extern.EitherType<String, lua.Table<Int, haxe.extern.EitherType<String, lua.Table.AnyTable>>>>;

	/**
		
		 Buffer number to show diagnostics from.
		 (default: current buffer)
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		
		 List of events that closes the floating window
	**/
	@:optional
	extern public var close_events : Null<lua.Table.AnyTable>;

	/**
		
		 If `true`, and if {focusable} is also `true`, focus an existing floating
		 window with the same {focus_id}
		 (default: `true`)
	**/
	@:optional
	extern public var focus : Null<Bool>;

	/**
		
		 If a popup with this id is opened, then focus it
	**/
	@:optional
	extern public var focus_id : Null<String>;

	/**
		
		 Make float focusable.
		 (default: `true`)
	**/
	@:optional
	extern public var focusable : Null<Bool>;

	/**
		
		 A function that takes a diagnostic as input and returns a string or nil.
		 If the return value is nil, the diagnostic is not displayed by the handler.
		 Else the output text is used to display the diagnostic.
		 Overrides the setting from |vim.diagnostic.config()|.
	**/
	@:optional
	extern public var format : Null<(diagnostic:nvim.type.vim.Diagnostic) -> Null<String>>;

	/**
		
		 String to use as the header for the floating window. If a table, it is
		 interpreted as a `[text, hl_group]` tuple.
		 Overrides the setting from |vim.diagnostic.config()|.
	**/
	@:optional
	extern public var header : Null<haxe.extern.EitherType<String, lua.Table.AnyTable>>;

	/**
		
		 Height of floating window
	**/
	@:optional
	extern public var height : Null<Int>;

	/**
		
		 Maximal height of floating window
	**/
	@:optional
	extern public var max_height : Null<Int>;

	/**
		
		 Maximal width of floating window
	**/
	@:optional
	extern public var max_width : Null<Int>;

	/**
		
		 Limit diagnostics to the given namespace(s).
	**/
	@:optional
	extern public var namespace : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	/**
		
		 offset to add to `col`
	**/
	@:optional
	extern public var offset_x : Null<Int>;

	/**
		
		 offset to add to `row`
	**/
	@:optional
	extern public var offset_y : Null<Int>;

	/**
		
		 If {scope} is "line" or "cursor", use this position rather than the cursor
		 position. If a number, interpreted as a line number; otherwise, a
		 (row, col) tuple.
	**/
	@:optional
	extern public var pos : Null<haxe.extern.EitherType<Int, lua.Table.AnyTable>>;

	/**
		
		 Prefix each diagnostic in the floating window:
		 - If a `function`, {i} is the index of the diagnostic being evaluated and
		   {total} is the total number of diagnostics displayed in the window. The
		   function should return a `string` which is prepended to each diagnostic
		   in the window as well as an (optional) highlight group which will be
		   used to highlight the prefix.
		 - If a `table`, it is interpreted as a `[text, hl_group]` tuple as
		   in |nvim_echo()|
		 - If a `string`, it is prepended to each diagnostic in the window with no
		   highlight.
		 Overrides the setting from |vim.diagnostic.config()|.
	**/
	@:optional
	extern public var prefix : Null<haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table.AnyTable, (diagnostic:nvim.type.vim.Diagnostic, i:Int, total:Int) -> nvim.helper.Multireturn<String, String, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>>>>;

	/**
		
		 (default: `'cursor'`)
	**/
	@:optional
	extern public var relative : Null<String>;

	/**
		
		 Show diagnostics from the whole buffer (`buffer`), the current cursor line
		 (`line`), or the current cursor position (`cursor`). Shorthand versions
		 are also accepted (`c` for `cursor`, `l` for `line`, `b` for `buffer`).
		 (default: `line`)
	**/
	@:optional
	extern public var scope : Null<String>;

	/**
		
		 See |diagnostic-severity|.
		 Overrides the setting from |vim.diagnostic.config()|.
	**/
	@:optional
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

	/**
		
		 Sort diagnostics by severity.
		 Overrides the setting from |vim.diagnostic.config()|.
		 (default: `false`)
	**/
	@:optional
	extern public var severity_sort : Null<haxe.extern.EitherType<Bool, { @:optional
	var reverse : Null<Bool>; }>>;

	/**
		
		 Include the diagnostic source in the message.
		 Use "if_many" to only show sources if there is more than one source of
		 diagnostics in the buffer. Otherwise, any truthy value means to always show
		 the diagnostic source.
		 Overrides the setting from |vim.diagnostic.config()|.
	**/
	@:optional
	extern public var source : Null<haxe.extern.EitherType<Bool, String>>;

	/**
		
		 Same as {prefix}, but appends the text to the diagnostic instead of
		 prepending it.
		 Overrides the setting from |vim.diagnostic.config()|.
	**/
	@:optional
	extern public var suffix : Null<haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table.AnyTable, (diagnostic:nvim.type.vim.Diagnostic, i:Int, total:Int) -> nvim.helper.Multireturn<String, String, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>>>>;

	@:optional
	extern public var title : Null<haxe.extern.EitherType<String, lua.Table<Int, lua.Table.AnyTable>>>;

	@:optional
	extern public var title_pos : Null<String>;

	/**
		
		 Width of floating window
	**/
	@:optional
	extern public var width : Null<Int>;

	/**
		
		 Wrap long lines
		 (default: `true`)
	**/
	@:optional
	extern public var wrap : Null<Bool>;

	/**
		
		 Character to wrap at for computing height when wrap is enabled
	**/
	@:optional
	extern public var wrap_at : Null<Int>;

	/**
		override `zindex`, defaults to 50
	**/
	@:optional
	extern public var zindex : Null<Int>;

}