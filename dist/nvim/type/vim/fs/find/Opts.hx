package nvim.type.vim.fs.find;

@:structInit class Opts {
	/**
		
		 Follow symbolic links.
		 (default: `false`)
	**/
	@:optional
	extern public var follow : Null<Bool>;

	/**
		
		 Stop searching after this many matches. Use `math.huge` for "unlimited".
		 (default: `1`)
	**/
	@:optional
	extern public var limit : Null<Float>;

	/**
		 @inlinedoc
		
		 Path to begin searching from, defaults to |current-directory|. Not expanded.
	**/
	@:optional
	extern public var path : Null<String>;

	/**
		
		 Stop searching when this directory is reached. The directory itself is not searched.
	**/
	@:optional
	extern public var stop : Null<String>;

	/**
		
		 Find only items of the given type. If omitted, all items that match {names} are included.
	**/
	@:optional
	extern public var type : Null<String>;

	/**
		
		 Search upward through parent directories. Otherwise, search child directories (recursively).
		 (default: `false`)
	**/
	@:optional
	extern public var upward : Null<Bool>;

}