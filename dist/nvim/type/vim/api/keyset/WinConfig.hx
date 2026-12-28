package nvim.type.vim.api.keyset;

@:structInit class WinConfig {
	extern public var _cmdline_offset : Null<Int>;

	extern public var anchor : Null<String>;

	extern public var border : Null<haxe.extern.EitherType<String, lua.Table<Int, Any>>>;

	extern public var bufpos : Null<lua.Table<Int, Int>>;

	extern public var col : Null<Float>;

	extern public var external : Null<Bool>;

	extern public var fixed : Null<Bool>;

	extern public var focusable : Null<Bool>;

	extern public var footer : Null<Any>;

	extern public var footer_pos : Null<String>;

	extern public var height : Null<Int>;

	extern public var hide : Null<Bool>;

	extern public var mouse : Null<Bool>;

	extern public var noautocmd : Null<Bool>;

	extern public var relative : Null<String>;

	extern public var row : Null<Float>;

	extern public var split : Null<String>;

	extern public var style : Null<String>;

	extern public var title : Null<Any>;

	extern public var title_pos : Null<String>;

	extern public var vertical : Null<Bool>;

	extern public var width : Null<Int>;

	extern public var win : Null<Int>;

	extern public var zindex : Null<Int>;

}