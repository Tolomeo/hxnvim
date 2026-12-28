package nvim.type.vim.tohtml;

@:structInit class VirtLines {
	extern public var integer : lua.Table<Int, lua.Table.AnyTable>;

}

@:structInit class Line {
	extern public var hide : Null<Bool>;

	/**
		(integer: (1-index, exclusive))
	**/
	extern public var integer : Null<nvim.type.vim.tohtml.Cell>;

	extern public var pre_text : lua.Table<Int, lua.Table.AnyTable>;

	extern public var virt_lines : VirtLines;

}