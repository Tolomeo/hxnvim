package nvim.type.vim.treesitter.get_node;

/**
	 Optional keyword arguments:
**/
@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Buffer number (nil or 0 for current buffer)
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		
		 Ignore injected languages
		 (default: true)
	**/
	@:optional
	extern public var ignore_injections : Null<Bool>;

	/**
		
		 Include anonymous nodes
		 (default: false)
	**/
	@:optional
	extern public var include_anonymous : Null<Bool>;

	/**
		
		 Parser language.
		 (default: from 'filetype')
	**/
	@:optional
	extern public var lang : Null<String>;

	/**
		
		 0-indexed (row, col) tuple. Required if {bufnr} is not the current buffer
		 (default: window-local cursor)
	**/
	@:optional
	extern public var pos : Null<lua.Table.AnyTable>;

}