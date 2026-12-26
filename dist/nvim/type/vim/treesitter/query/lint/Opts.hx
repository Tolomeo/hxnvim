package nvim.type.vim.treesitter.query.lint;

/**
	 Optional keyword arguments:
**/
@:structInit class Opts {
	/**
		
		 Just clear current lint errors
	**/
	extern public var clear : Bool;

	/**
		 @inlinedoc
		
		 Language(s) to use for checking the query.
		 If multiple languages are specified, queries are validated for all of them
	**/
	@:optional
	extern public var langs : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}