package nvim.type.vim.treesitter.dev;

@:structInit class Node {
	/**
		Depth of this node in the tree
	**/
	extern public var depth : Int;

	/**
		Node field
	**/
	@:optional
	extern public var field : Null<String>;

	/**
		Source language of this node
	**/
	extern public var lang : String;

	/**
		Treesitter node
	**/
	extern public var node : nvim.type.TSNode;

	/**
		Text displayed in the inspector for this node. Not computed until the
	**/
	@:optional
	extern public var text : Null<String>;

}