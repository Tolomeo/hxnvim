package nvim.type.vim.diagnostic.setloclist;

/**
	Configuration table with the following keys:
**/
@:structInit class Opts {
	/**
		
		 A function that takes a diagnostic as input and returns a string or nil.
		 If the return value is nil, the diagnostic is not displayed in the location list.
		 Else the output text is used to display the diagnostic.
	**/
	extern public var format : Null<(diagnostic:nvim.type.vim.Diagnostic) -> Null<String>>;

	/**
		 @inlinedoc
		
		 Only add diagnostics from the given namespace(s).
	**/
	extern public var namespace : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	/**
		
		 Open the location list after setting.
		 (default: `true`)
	**/
	extern public var open : Null<Bool>;

	/**
		
		 See |diagnostic-severity|.
	**/
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

	/**
		
		 Title of the location list. Defaults to "Diagnostics".
	**/
	extern public var title : Null<String>;

	/**
		
		 Window number to set location list for.
		 (default: `0`)
	**/
	extern public var winnr : Null<Int>;

}