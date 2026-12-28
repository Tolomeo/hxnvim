package nvim.type.vim.fs.find;

@:structInit class Opts {
	/**
		
		 Follow symbolic links.
		 (default: `false`)
	**/
	extern public var follow : Null<Bool>;

	/**
		
		 Stop searching after this many matches. Use `math.huge` for "unlimited".
		 (default: `1`)
	**/
	extern public var limit : Null<Float>;

	/**
		 @inlinedoc
		
		 Path to begin searching from, defaults to |current-directory|. Not expanded.
	**/
	extern public var path : Null<String>;

	/**
		
		 Stop searching when this directory is reached. The directory itself is not searched.
	**/
	extern public var stop : Null<String>;

	/**
		
		 Find only items of the given type. If omitted, all items that match {names} are included.
	**/
	extern public var type : Null<String>;

	/**
		
		 Search upward through parent directories. Otherwise, search child directories (recursively).
		 (default: `false`)
	**/
	extern public var upward : Null<Bool>;

}