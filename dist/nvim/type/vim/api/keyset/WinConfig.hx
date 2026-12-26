package nvim.type.vim.api.keyset;

@:structInit class WinConfig {
	@:optional
	extern public var _cmdline_offset : Null<Int>;

	@:optional
	extern public var anchor : Null<String>;

	@:optional
	extern public var border : Null<haxe.extern.EitherType<String, lua.Table<Int, Any>>>;

	@:optional
	extern public var bufpos : Null<lua.Table<Int, Int>>;

	@:optional
	extern public var col : Null<Float>;

	@:optional
	extern public var external : Null<Bool>;

	@:optional
	extern public var fixed : Null<Bool>;

	@:optional
	extern public var focusable : Null<Bool>;

	@:optional
	extern public var footer : Null<Any>;

	@:optional
	extern public var footer_pos : Null<String>;

	@:optional
	extern public var height : Null<Int>;

	@:optional
	extern public var hide : Null<Bool>;

	@:optional
	extern public var mouse : Null<Bool>;

	@:optional
	extern public var noautocmd : Null<Bool>;

	@:optional
	extern public var relative : Null<String>;

	@:optional
	extern public var row : Null<Float>;

	@:optional
	extern public var split : Null<String>;

	@:optional
	extern public var style : Null<String>;

	@:optional
	extern public var title : Null<Any>;

	@:optional
	extern public var title_pos : Null<String>;

	@:optional
	extern public var vertical : Null<Bool>;

	@:optional
	extern public var width : Null<Int>;

	@:optional
	extern public var win : Null<Int>;

	@:optional
	extern public var zindex : Null<Int>;

}