package nvim.type.vim.fn.getbufinfo;

@:structInit class Dict {
	@:optional
	extern public var buflisted : Null<Int>;

	@:optional
	extern public var bufloaded : Null<Int>;

	@:optional
	extern public var bufmodified : Null<Int>;

}