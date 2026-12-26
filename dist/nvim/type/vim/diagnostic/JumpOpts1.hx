package nvim.type.vim.diagnostic;

/**
	 @nodoc
**/
@:structInit class JumpOpts1 {
	/**
		
		 Go to the diagnostic with the highest severity.
		 (default: `false`)
	**/
	@:optional
	extern private var _highest : Null<Bool>;

	/**
		
		 The number of diagnostics to move by, starting from {pos}. A positive
		 integer moves forward by {count} diagnostics, while a negative integer moves
		 backward by {count} diagnostics. Mutually exclusive with {diagnostic}.
	**/
	@:optional
	extern public var count : Null<Int>;

	/**
		(deprecated) use pos
	**/
	@:optional
	extern public var cursor_position : Null<lua.Table.AnyTable>;

	/**
		
		 The diagnostic to jump to. Mutually exclusive with {count}, {namespace},
		 and {severity}.
	**/
	@:optional
	extern public var diagnostic : Null<nvim.type.vim.Diagnostic>;

	/**
		
		 Limit diagnostics to only enabled or disabled. If nil, enablement is ignored.
		 See |vim.diagnostic.enable()|
		 (default: `nil`)
	**/
	@:optional
	extern public var enabled : Null<Bool>;

	/**
		(deprecated) use on_jump
	**/
	@:optional
	extern public var float : Null<haxe.extern.EitherType<Bool, lua.Table.AnyTable>>;

	/**
		
		 Limit diagnostics to those spanning the specified line number.
	**/
	@:optional
	extern public var lnum : Null<Int>;

	/**
		
		 Limit diagnostics to one or more namespaces.
	**/
	@:optional
	extern public var namespace : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	/**
		
		 Optional callback invoked with the diagnostic that was jumped to.
	**/
	@:optional
	extern public var on_jump : Null<(?diagnostic:nvim.type.vim.Diagnostic, bufnr:Int) -> Dynamic>;

	/**
		
		 Cursor position as a `(row, col)` tuple. See |nvim_win_get_cursor()|. Used
		 to find the nearest diagnostic when {count} is used. Only used when {count}
		 is non-nil. Default is the current cursor position.
	**/
	@:optional
	extern public var pos : Null<lua.Table.AnyTable>;

	/**
		
		 See |diagnostic-severity|.
	**/
	@:optional
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

	/**
		(deprecated) use winid
	**/
	@:optional
	extern public var win_id : Null<Int>;

	/**
		 Window ID
		 (default: `0`)
	**/
	@:optional
	extern public var winid : Null<Int>;

	/**
		
		 Whether to loop around file or not. Similar to 'wrapscan'.
		 (default: `true`)
	**/
	@:optional
	extern public var wrap : Null<Bool>;

}