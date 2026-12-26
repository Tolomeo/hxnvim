package nvim.type.vim.undotree;

@:structInit class GraphLine {
	extern public var index : Int;

	/**
		for branch-index in `remove+branch`
	**/
	@:optional
	extern public var index2 : Null<Int>;

	extern public var kind : String;

	extern public var node : haxe.extern.EitherType<Int, lua.Table<Int, Int>>;

	extern public var node_count : Int;

}