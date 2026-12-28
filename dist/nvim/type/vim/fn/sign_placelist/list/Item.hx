package nvim.type.vim.fn.sign_placelist.list;

@:structInit class Item {
	extern public var buffer : haxe.extern.EitherType<String, Int>;

	extern public var group : Null<String>;

	extern public var id : Null<Int>;

	extern public var lnum : Null<haxe.extern.EitherType<String, Int>>;

	extern public var name : String;

	extern public var priority : Null<Int>;

}