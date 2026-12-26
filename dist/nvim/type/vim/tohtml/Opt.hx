package nvim.type.vim.tohtml;

@:structInit class Opt {
	/**
		
		 Fonts to use.
		 (default: `guifont`)
	**/
	@:optional
	extern public var font : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

	/**
		
		 Show line numbers.
		 (default: `false`)
	**/
	@:optional
	extern public var number_lines : Null<Bool>;

	/**
		
		 Range of rows to use.
		 (default: entire buffer)
	**/
	@:optional
	extern public var range : Null<lua.Table<Int, Int>>;

	/**
		 @inlinedoc
		
		 Title tag to set in the generated HTML code.
		 (default: buffer name)
	**/
	@:optional
	extern public var title : Null<haxe.extern.EitherType<String, Bool>>;

	/**
		
		 Width used for items which are either right aligned or repeat a character
		 infinitely.
		 (default: 'textwidth' if non-zero or window width otherwise)
	**/
	@:optional
	extern public var width : Null<Int>;

}