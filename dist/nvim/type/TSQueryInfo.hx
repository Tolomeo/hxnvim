package nvim.type;

@:structInit class TSQueryInfo {
	extern public var captures : lua.Table<Int, String>;

	extern public var patterns : lua.Table<Int, lua.Table<Int, lua.Table<Int, haxe.extern.EitherType<String, Int>>>>;

}