package nvim.type.vim.tohtml;

@:structInit class Cell {
	/**
		start
	**/
	extern public var 1 : lua.Table<Int, Int>;

	/**
		close
	**/
	extern public var 2 : lua.Table<Int, Int>;

	/**
		virt_text
	**/
	extern public var 3 : lua.Table<Int, lua.Table<Int, Any>>;

	/**
		overlay_text
	**/
	extern public var 4 : lua.Table<Int, lua.Table<Int, Any>>;

}