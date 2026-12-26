package nvim.type.vim.pack;

/**
	 @inlinedoc
**/
@:structInit class PlugData {
	/**
		Whether plugin was added via |vim.pack.add()| to current session.
	**/
	extern public var active : Bool;

	/**
		Available Git branches (first is default). Missing if `info=false`.
	**/
	@:optional
	extern public var branches : Null<lua.Table<Int, String>>;

	/**
		Plugin's path on disk.
	**/
	extern public var path : String;

	/**
		Current Git revision.
	**/
	extern public var rev : String;

	/**
		A |vim.pack.Spec| with resolved `name`.
	**/
	extern public var spec : nvim.type.vim.pack.SpecResolved;

	/**
		Available Git tags. Missing if `info=false`.
	**/
	@:optional
	extern public var tags : Null<lua.Table<Int, String>>;

}