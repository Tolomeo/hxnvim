package nvim.type.vim.fn.sign_placelist.list;

@:structInit class Item {
	extern public var buffer : haxe.extern.EitherType<String, Int>;

	@:optional
	extern public var group : Null<String>;

	@:optional
	extern public var id : Null<Int>;

	@:optional
	extern public var lnum : Null<haxe.extern.EitherType<String, Int>>;

	extern public var name : String;

	@:optional
	extern public var priority : Null<Int>;

}