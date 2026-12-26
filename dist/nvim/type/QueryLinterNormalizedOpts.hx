package nvim.type;

@:structInit class QueryLinterNormalizedOpts {
	extern public var clear : Bool;

	extern public var langs : lua.Table<Int, String>;

}