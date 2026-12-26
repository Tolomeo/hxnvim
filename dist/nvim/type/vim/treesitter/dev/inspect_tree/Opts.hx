package nvim.type.vim.treesitter.dev.inspect_tree;

@:structInit class Opts {
	/**
		
		 Buffer to draw the tree into. If omitted, a new buffer is created.
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		
		 Vimscript command to create the window. Default value is "60vnew".
		 Only used when {winid} is nil.
	**/
	@:optional
	extern public var command : Null<String>;

	/**
		 @inlinedoc
		
		 The language of the source buffer. If omitted, the filetype of the source
		 buffer is used.
	**/
	@:optional
	extern public var lang : Null<String>;

	/**
		
		 Title of the window. If a function, it accepts the buffer number of the
		 source buffer as its only argument and should return a string.
	**/
	extern public var title : haxe.extern.EitherType<String, (bufnr:Int) -> Null<String>>;

	/**
		
		 Window id to display the tree buffer in. If omitted, a new window is
		 created with {command}.
	**/
	@:optional
	extern public var winid : Null<Int>;

}