package nvim.type.vim.api.keyset;

@:structInit class CommandInfo {
	@:optional
	extern public var addr : Null<String>;

	extern public var bang : Bool;

	extern public var bar : Bool;

	@:optional
	extern public var callback : Null<haxe.Constraints.Function>;

	@:optional
	extern public var complete : Null<haxe.extern.EitherType<String, haxe.Constraints.Function>>;

	@:optional
	extern public var complete_arg : Null<String>;

	@:optional
	extern public var count : Null<String>;

	extern public var definition : String;

	extern public var keepscript : Bool;

	extern public var name : String;

	extern public var nargs : String;

	@:optional
	extern public var preview : Null<haxe.Constraints.Function>;

	@:optional
	extern public var range : Null<String>;

	extern public var register : Bool;

	extern public var script_id : Int;

}