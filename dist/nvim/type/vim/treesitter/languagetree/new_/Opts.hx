package nvim.type.vim.treesitter.languagetree.new_;

/**
	Optional arguments:
**/
@:structInit class Opts {
	@:optional
	extern public var injections : Null<lua.Table<String, String>>;

	/**
		Deprecated
	**/
	@:optional
	extern public var queries : Null<lua.Table<String, String>>;

}