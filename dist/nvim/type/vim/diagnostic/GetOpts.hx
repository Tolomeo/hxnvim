package nvim.type.vim.diagnostic;

/**
	 A table with the following keys:
**/
@:structInit class GetOpts {
	/**
		
		 Limit diagnostics to only enabled or disabled. If nil, enablement is ignored.
		 See |vim.diagnostic.enable()|
		 (default: `nil`)
	**/
	extern public var enabled : Null<Bool>;

	/**
		
		 Limit diagnostics to those spanning the specified line number.
	**/
	extern public var lnum : Null<Int>;

	/**
		
		 Limit diagnostics to one or more namespaces.
	**/
	extern public var namespace : Null<haxe.extern.EitherType<Int, lua.Table<Int, Int>>>;

	/**
		
		 See |diagnostic-severity|.
	**/
	extern public var severity : Null<nvim.type.vim.diagnostic.SeverityFilter>;

}