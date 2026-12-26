package nvim.type.vim;

/**
	 [diagnostic-structure](file:///usr/local/share/nvim/runtime/lua/vim)
	
	 Diagnostics use the same indexing as the rest of the Nvim API (i.e. 0-based
	 rows and columns). |api-indexing|
**/
@:structInit class Diagnostic {
	@:optional
	extern public var _extmark_id : Null<Int>;

	@:optional
	extern public var _tags : Null<{ var deprecated : Bool; var unnecessary : Bool; }>;

	/**
		Buffer number
	**/
	extern public var bufnr : Int;

	/**
		
		 The diagnostic code
	**/
	@:optional
	extern public var code : Null<haxe.extern.EitherType<String, Int>>;

	/**
		The starting column of the diagnostic (0-indexed)
	**/
	extern public var col : Int;

	/**
		The final column of the diagnostic (0-indexed)
	**/
	extern public var end_col : Int;

	/**
		The final line of the diagnostic (0-indexed)
	**/
	extern public var end_lnum : Int;

	/**
		
		 The starting line of the diagnostic (0-indexed)
	**/
	extern public var lnum : Int;

	/**
		
		 The diagnostic text
	**/
	extern public var message : String;

	@:optional
	extern public var namespace : Null<Int>;

	/**
		The severity of the diagnostic |vim.diagnostic.severity|
	**/
	extern public var severity : nvim.type.vim.diagnostic.Severity;

	/**
		
		 The source of the diagnostic
	**/
	@:optional
	extern public var source : Null<String>;

	/**
		arbitrary data plugins can add
	**/
	@:optional
	extern public var user_data : Null<Any>;

}