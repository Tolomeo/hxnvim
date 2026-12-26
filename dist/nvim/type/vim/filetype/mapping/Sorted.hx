package nvim.type.vim.filetype.mapping;

@:structInit class Sorted {
	/**
		parent pattern
	**/
	extern public var 1 : String;

	/**
		pattern
	**/
	extern public var 2 : String;

	extern public var 3 : haxe.extern.EitherType<String, nvim.type.vim.filetype.Mapfn>;

	/**
		priority
	**/
	extern public var 4 : Int;

}