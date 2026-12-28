package nvim.type.vim.tohtml;

@:structInit class VirtLines {

}

@:structInit class Line {
	extern public var hide : Null<Bool>;

	extern public var pre_text : lua.Table<Int, lua.Table.AnyTable>;

	extern public var virt_lines : VirtLines;

}