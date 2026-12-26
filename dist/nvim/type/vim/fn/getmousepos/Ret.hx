package nvim.type.vim.fn.getmousepos;

@:structInit class Ret {
	extern public var column : Int;

	extern public var line : Int;

	extern public var screencol : Int;

	extern public var screenrow : Int;

	extern public var wincol : Int;

	extern public var winid : Int;

	extern public var winrow : Int;

}