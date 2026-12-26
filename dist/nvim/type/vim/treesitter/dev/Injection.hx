package nvim.type.vim.treesitter.dev;

@:structInit class Injection {
	/**
		Source language of this injection
	**/
	extern public var lang : String;

	/**
		Root node of the injection
	**/
	extern public var root : nvim.type.TSNode;

}