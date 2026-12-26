package nvim.type.vim._option;

/**
	 @nodoc
**/
@:structInit class Info {
	extern public var allows_duplicates : Bool;

	extern public var commalist : Bool;

	@:native("default")
	extern public var default_ : haxe.extern.EitherType<Bool, haxe.extern.EitherType<String, Int>>;

	extern public var flaglist : Bool;

	extern public var global_local : Bool;

	extern public var last_set_chan : Int;

	extern public var last_set_linenr : Int;

	extern public var last_set_sid : Int;

	extern public var metatype : String;

	extern public var name : String;

	extern public var scope : String;

	extern public var shortname : String;

	extern public var type : String;

	extern public var was_set : Bool;

}