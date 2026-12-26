package nvim.type.vim.diagnostic.setqflist;

/**
	 Configuration table with the following keys:
**/
@:structInit class Opts {
	/**
		
		 A function that takes a diagnostic as input and returns a string or nil.
		 If the return value is nil, the diagnostic is not displayed in the quickfix list.
		 Else the output text is used to display the diagnostic.
	**/
	@:optional
	extern public var format : Null<(diagnostic:nvim.type.vim.Diagnostic) -> Null<String>>;

	/**
		 @inlinedoc
		
		 Only add diagnostics from the given namespace(s).
	**/
	@:optional
	extern public var namespace : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	/**
		
		 Open quickfix list after setting.
		 (default: `true`)
	**/
	@:optional
	extern public var open : Null<Bool>;

	/**
		
		 See |diagnostic-severity|.
	**/
	@:optional
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

	/**
		
		 Title of quickfix list. Defaults to "Diagnostics". If there's already a quickfix list with this
		 title, it's updated. If not, a new quickfix list is created.
	**/
	@:optional
	extern public var title : Null<String>;

}