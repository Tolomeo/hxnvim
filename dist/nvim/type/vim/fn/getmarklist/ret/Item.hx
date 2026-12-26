package nvim.type.vim.fn.getmarklist.ret;

@:structInit class Pos {
	extern public var 1 : Int;

	extern public var 2 : Int;

	extern public var 3 : Int;

	extern public var 4 : Int;

}

@:structInit class Item {
	extern public var file : String;

	extern public var mark : String;

	extern public var pos : Pos;

}