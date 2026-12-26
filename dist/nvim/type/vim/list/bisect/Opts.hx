package nvim.type.vim.list.bisect;

@:structInit class Opts {
	/**
		
		 Specifies the search variant.
		   - "lower": returns the first position
		     where inserting {val} keeps the list sorted.
		   - "upper": returns the last position
		     where inserting {val} keeps the list sorted..
		 (default: `'lower'`)
	**/
	@:optional
	extern public var bound : Null<String>;

	/**
		
		 End index of the list, exclusive.
		 (default: `#t + 1`)
	**/
	@:optional
	extern public var hi : Null<Int>;

	/**
		
		 Optional, compare the return value instead of the {val} itself if provided.
	**/
	@:optional
	extern public var key : Null<(val:Any) -> Any>;

	/**
		
		 Start index of the list.
		 (default: `1`)
	**/
	@:optional
	extern public var lo : Null<Int>;

}