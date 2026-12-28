package nvim.type.vim.quickfix;

@:structInit class Entry {
	/**
		 buffer number; must be the number of a valid buffer
	**/
	extern public var bufnr : Null<Int>;

	/**
		
		 column number
	**/
	extern public var col : Null<Int>;

	/**
		
		 end column, if the item spans multiple columns
	**/
	extern public var end_col : Null<Int>;

	/**
		
		 end of lines, if the item spans multiple lines
	**/
	extern public var end_lnum : Null<Int>;

	/**
		
		 name of a file; only used when "bufnr" is not
		 present or it is invalid.
	**/
	extern public var filename : Null<String>;

	/**
		
		 line number in the file
	**/
	extern public var lnum : Null<Int>;

	/**
		
		 name of a module; if given it will be used in
		 quickfix error window instead of the filename.
	**/
	extern public var module : Null<String>;

	/**
		
		 error number
	**/
	extern public var nr : Null<Int>;

	/**
		
		 search pattern used to locate the error
	**/
	extern public var pattern : Null<String>;

	/**
		
		 description of the error
	**/
	extern public var text : Null<String>;

	/**
		
		 single-character error type, 'E', 'W', etc.
	**/
	extern public var type : Null<String>;

	/**
		
		 custom data associated with the item, can be
		 any type.
	**/
	extern public var user_data : Null<Any>;

	/**
		
		 recognized error message
	**/
	extern public var valid : Null<Bool>;

	/**
		
		 when non-zero: "col" is visual column
		 when zero: "col" is byte index
	**/
	extern public var vcol : Null<Int>;

}