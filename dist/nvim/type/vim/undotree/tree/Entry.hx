package nvim.type.vim.undotree.tree;

@:structInit class Entry {
	extern public var child : lua.Table<Int, Int>;

	extern public var time : Int;

}