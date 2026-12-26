package nvim.type.vim.fn.getmatches.ret;

/**
	all strings of format 'pos%d'
**/
@:structInit class String {
	extern public var 1 : Int;

	extern public var 2 : Int;

	extern public var 3 : Int;

}

@:structInit class Item {
	@:optional
	extern public var conceal : Null<String>;

	extern public var group : String;

	extern public var id : Int;

	@:optional
	extern public var pattern : Null<String>;

	extern public var priority : Int;

	/**
		all strings of format 'pos%d'
	**/
	extern public var string : String;

}