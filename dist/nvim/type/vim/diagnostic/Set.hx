package nvim.type.vim.diagnostic;

/**
	 Diagnostics use the same indexing as the rest of the Nvim API (i.e. 0-based
	 rows and columns). |api-indexing|
**/
@:structInit class Set {
	extern public var _tags : Null<{ var deprecated : Bool; var unnecessary : Bool; }>;

	/**
		
		 The diagnostic code
	**/
	extern public var code : Null<haxe.extern.EitherType<String, Int>>;

	/**
		
		 The starting column of the diagnostic (0-indexed)
		 (default: `0`)
	**/
	extern public var col : Null<Int>;

	/**
		
		 The final column of the diagnostic (0-indexed)
		 (default: `col`)
	**/
	extern public var end_col : Null<Int>;

	/**
		
		 The final line of the diagnostic (0-indexed)
		 (default: `lnum`)
	**/
	extern public var end_lnum : Null<Int>;

	/**
		
		 The starting line of the diagnostic (0-indexed)
	**/
	extern public var lnum : Int;

	/**
		
		 The diagnostic text
	**/
	extern public var message : String;

	/**
		
		 The severity of the diagnostic |vim.diagnostic.severity|
		 (default: `vim.diagnostic.severity.ERROR`)
	**/
	extern public var severity : Null<nvim.type.vim.diagnostic.Severity>;

	/**
		
		 The source of the diagnostic
	**/
	extern public var source : Null<String>;

	/**
		arbitrary data plugins can add
	**/
	extern public var user_data : Null<Any>;

}