package nvim.type.vim.fn.getmarklist.ret;

@:structInit class Pos {

}

@:structInit class Item {
	extern public var file : String;

	extern public var mark : String;

	extern public var pos : Pos;

}