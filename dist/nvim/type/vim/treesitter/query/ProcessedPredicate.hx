package nvim.type.vim.treesitter.query;

@:structInit class ProcessedPredicate {
	/**
		predicate name
	**/
	extern public var 1 : String;

	/**
		should match
	**/
	extern public var 2 : Bool;

	/**
		the original predicate
	**/
	extern public var 3 : lua.Table<Int, haxe.extern.EitherType<String, Int>>;

}