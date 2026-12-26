package nvim.type.vim.api.keyset;

@:structInit class WinConfigRet {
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

	extern public var external : Bool;

	@:optional
	extern public var fixed : Void;

	extern public var focusable : Bool;

	@:optional
	extern public var footer : Void;

	@:optional
	extern public var footer_pos : Void;

	extern public var height : Int;

	extern public var hide : Bool;

	extern public var mouse : Bool;

	@:optional
	extern public var noautocmd : Void;

	extern public var relative : String;

	@:optional
	extern public var row : Null<Float>;

	@:optional
	extern public var split : Null<String>;

	@:optional
	extern public var style : Void;

	@:optional
	extern public var title : Void;

	@:optional
	extern public var title_pos : Void;

	@:optional
	extern public var vertical : Void;

	extern public var width : Int;

	@:optional
	extern public var win : Null<Int>;

	@:optional
	extern public var zindex : Null<Int>;

}