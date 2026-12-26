package nvim.type.nvim.spellfile;

@:structInit class Info {
	extern public var dir : String;

	extern public var encoding : String;

	/**
		 @inlinedoc
	**/
	extern public var files : lua.Table<Int, String>;

	extern public var key : String;

	extern public var lang : String;

}