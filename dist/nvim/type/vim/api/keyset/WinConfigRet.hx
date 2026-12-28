package nvim.type.vim.api.keyset;

@:structInit class WinConfigRet {
	extern public var _cmdline_offset : Null<Int>;

	extern public var anchor : Null<String>;

	extern public var border : Null<haxe.extern.EitherType<String, lua.Table<Int, Any>>>;

	extern public var bufpos : Null<lua.Table<Int, Int>>;

	extern public var col : Null<Float>;

	extern public var external : Bool;

	extern public var fixed : Void;

	extern public var focusable : Bool;

	extern public var footer : Void;

	extern public var footer_pos : Void;

	extern public var height : Int;

	extern public var hide : Bool;

	extern public var mouse : Bool;

	extern public var noautocmd : Void;

	extern public var relative : String;

	extern public var row : Null<Float>;

	extern public var split : Null<String>;

	extern public var style : Void;

	extern public var title : Void;

	extern public var title_pos : Void;

	extern public var vertical : Void;

	extern public var width : Int;

	extern public var win : Null<Int>;

	extern public var zindex : Null<Int>;

}