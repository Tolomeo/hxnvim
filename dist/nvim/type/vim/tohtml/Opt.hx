package nvim.type.vim.tohtml;

@:structInit class Opt {
	/**
		
		 Fonts to use.
		 (default: `guifont`)
	**/
	extern public var font : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

	/**
		
		 Show line numbers.
		 (default: `false`)
	**/
	extern public var number_lines : Null<Bool>;

	/**
		
		 Range of rows to use.
		 (default: entire buffer)
	**/
	extern public var range : Null<lua.Table<Int, Int>>;

	/**
		 @inlinedoc
		
		 Title tag to set in the generated HTML code.
		 (default: buffer name)
	**/
	extern public var title : Null<haxe.extern.EitherType<String, Bool>>;

	/**
		
		 Width used for items which are either right aligned or repeat a character
		 infinitely.
		 (default: 'textwidth' if non-zero or window width otherwise)
	**/
	extern public var width : Null<Int>;

}