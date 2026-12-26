package nvim.type.vim.fn.sign_getplaced;

@:structInit class Dict {
	@:optional
	extern public var group : Null<String>;

	@:optional
	extern public var id : Null<Int>;

	@:optional
	extern public var lnum : Null<haxe.extern.EitherType<String, Int>>;

}