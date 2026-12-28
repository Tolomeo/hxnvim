package nvim.type;

@:structInit class STCurrentResult {
	/**
		cache of highlight ranges for this document version
	**/
	extern public var highlights : Null<lua.Table<Int, nvim.type.STTokenRange>>;

	/**
		whether the namespace was cleared for this result yet
	**/
	extern public var namespace_cleared : Null<Bool>;

	/**
		resultId from the server; used with delta requests
	**/
	extern public var result_id : Null<String>;

	/**
		raw token array as received by the server. used for calculating delta responses
	**/
	extern public var tokens : Null<lua.Table<Int, Int>>;

	/**
		document version associated with this result
	**/
	extern public var version : Null<Int>;

}