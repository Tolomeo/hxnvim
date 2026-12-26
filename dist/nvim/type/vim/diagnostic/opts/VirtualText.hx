package nvim.type.vim.diagnostic.opts;

@:structInit class VirtualText {
	/**
		
		 Show or hide diagnostics based on the current cursor line.  If `true`, only diagnostics on the
		 current cursor line are shown.  If `false`, all diagnostics are shown except on the current
		 cursor line.  If `nil`, all diagnostics are shown.
		 (default `nil`)
	**/
	@:optional
	extern public var current_line : Null<Bool>;

	/**
		
		 If not nil, the return value is the text used to display the diagnostic. Example:
		 ```lua
		 function(diagnostic)
		   if diagnostic.severity == vim.diagnostic.severity.ERROR then
		     return string.format("E: %s", diagnostic.message)
		   end
		   return diagnostic.message
		 end
		 ```
		 If the return value is nil, the diagnostic is not displayed by the handler.
	**/
	@:optional
	extern public var format : Null<(diagnostic:nvim.type.vim.Diagnostic) -> Null<String>>;

	/**
		
		 See |nvim_buf_set_extmark()|.
	**/
	@:optional
	extern public var hl_mode : Null<String>;

	/**
		
		 Prepend diagnostic message with prefix. If a `function`, {i} is the index
		 of the diagnostic being evaluated, and {total} is the total number of
		 diagnostics for the line. This can be used to render diagnostic symbols
		 or error codes.
	**/
	@:optional
	extern public var prefix : Null<haxe.extern.EitherType<String, (diagnostic:nvim.type.vim.Diagnostic, i:Int, total:Int) -> String>>;

	/**
		
		 Only show virtual text for diagnostics matching the given
		 severity |diagnostic-severity|
	**/
	@:optional
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

	/**
		
		 Include the diagnostic source in virtual text. Use `'if_many'` to only
		 show sources if there is more than one diagnostic source in the buffer.
		 Otherwise, any truthy value means to always show the diagnostic source.
	**/
	@:optional
	extern public var source : Null<haxe.extern.EitherType<Bool, String>>;

	/**
		
		 Amount of empty spaces inserted at the beginning of the virtual text.
	**/
	@:optional
	extern public var spacing : Null<Int>;

	/**
		
		 Append diagnostic message with suffix.
		 This can be used to render an LSP diagnostic error code.
	**/
	@:optional
	extern public var suffix : Null<haxe.extern.EitherType<String, (diagnostic:nvim.type.vim.Diagnostic) -> String>>;

	/**
		
		 See |nvim_buf_set_extmark()|.
	**/
	@:optional
	extern public var virt_text : Null<lua.Table<Int, lua.Table.AnyTable>>;

	/**
		
		 See |nvim_buf_set_extmark()|.
	**/
	@:optional
	extern public var virt_text_hide : Null<Bool>;

	/**
		
		 See |nvim_buf_set_extmark()|.
	**/
	@:optional
	extern public var virt_text_pos : Null<String>;

	/**
		
		 See |nvim_buf_set_extmark()|.
	**/
	@:optional
	extern public var virt_text_win_col : Null<Int>;

}