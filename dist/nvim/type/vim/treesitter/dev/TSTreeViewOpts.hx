package nvim.type.vim.treesitter.dev;

@:structInit class TSTreeViewOpts {
	/**
		If true, display anonymous nodes.
	**/
	extern public var anon : Bool;

	/**
		Number of spaces to indent nested lines.
	**/
	extern public var indent : Int;

	/**
		If true, display the language alongside each node.
	**/
	extern public var lang : Bool;

}