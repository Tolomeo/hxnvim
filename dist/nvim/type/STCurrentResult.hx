package nvim.type;

@:structInit class STCurrentResult {
	/**
		cache of highlight ranges for this document version
	**/
	@:optional
	extern public var highlights : Null<lua.Table<Int, nvim.type.STTokenRange>>;

	/**
		whether the namespace was cleared for this result yet
	**/
	@:optional
	extern public var namespace_cleared : Null<Bool>;

	/**
		resultId from the server; used with delta requests
	**/
	@:optional
	extern public var result_id : Null<String>;

	/**
		raw token array as received by the server. used for calculating delta responses
	**/
	@:optional
	extern public var tokens : Null<lua.Table<Int, Int>>;

	/**
		document version associated with this result
	**/
	@:optional
	extern public var version : Null<Int>;

}