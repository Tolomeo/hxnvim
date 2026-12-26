package nvim.type.vim.fn.sign_unplacelist.list;

@:structInit class Item {
	@:optional
	extern public var buffer : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var group : Null<String>;

	@:optional
	extern public var id : Null<Int>;

}