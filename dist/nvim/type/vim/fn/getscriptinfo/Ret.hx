package nvim.type.vim.fn.getscriptinfo;

@:structInit class Ret {
	extern public var autoload : Bool;

	@:optional
	extern public var functions : Null<lua.Table<Int, String>>;

	extern public var name : String;

	extern public var sid : String;

	@:optional
	extern public var variables : Null<lua.Table<String, Any>>;

	extern public var version : Int;

}