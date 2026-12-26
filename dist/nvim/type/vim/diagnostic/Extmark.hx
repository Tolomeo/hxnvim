package nvim.type.vim.diagnostic;

@:structInit class Extmark {
	/**
		extmark_id
	**/
	extern public var 1 : Int;

	/**
		row
	**/
	extern public var 2 : Int;

	/**
		col
	**/
	extern public var 3 : Int;

	@:optional
	extern public var 4 : Null<nvim.type.vim.api.keyset.ExtmarkDetails>;

}