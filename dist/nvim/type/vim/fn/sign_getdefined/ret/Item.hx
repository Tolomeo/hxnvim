package nvim.type.vim.fn.sign_getdefined.ret;

@:structInit class Item {
	@:optional
	extern public var culhl : Null<String>;

	@:optional
	extern public var icon : Null<String>;

	@:optional
	extern public var linehl : Null<String>;

	extern public var name : String;

	@:optional
	extern public var numhl : Null<String>;

	extern public var text : String;

	@:optional
	extern public var texthl : Null<String>;

}