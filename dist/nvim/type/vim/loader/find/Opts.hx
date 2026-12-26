package nvim.type.vim.loader.find;

@:structInit class Opts {
	/**
		
		 Search for all matches.
		 (default: `false`)
	**/
	@:optional
	extern public var all : Null<Bool>;

	/**
		
		 Extra paths to search for modname
		 (default: `{}`)
	**/
	@:optional
	extern public var paths : Null<lua.Table<Int, String>>;

	/**
		
		 List of patterns to use when searching for modules.
		 A pattern is a string added to the basename of the Lua module being searched.
		 (default: `{"/init.lua", ".lua"}`)
	**/
	@:optional
	extern public var patterns : Null<lua.Table<Int, String>>;

	/**
		 @inlinedoc
		
		 Search for modname in the runtime path.
		 (default: `true`)
	**/
	@:optional
	extern public var rtp : Null<Bool>;

}