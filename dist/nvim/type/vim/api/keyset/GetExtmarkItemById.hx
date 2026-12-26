package nvim.type.vim.api.keyset;

@:structInit class GetExtmarkItemById {
	/**
		row
	**/
	extern public var 1 : Int;

	/**
		col
	**/
	extern public var 2 : Int;

	@:optional
	extern public var 3 : Null<nvim.type.vim.api.keyset.ExtmarkDetails>;

}