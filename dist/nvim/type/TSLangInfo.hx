package nvim.type;

@:structInit class TSLangInfo {
	extern public var _wasm : Bool;

	extern public var abi_version : Int;

	extern public var fields : lua.Table<Int, String>;

	/**
		ABI 15 only
	**/
	@:optional
	extern public var metadata : Null<nvim.type.TSLangMetadata>;

	extern public var state_count : Int;

	extern public var supertypes : lua.Table<String, lua.Table<Int, String>>;

	extern public var symbols : lua.Table<String, Bool>;

}