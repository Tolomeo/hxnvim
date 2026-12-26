package nvim.type.vim.undotree;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Buffer to draw the tree into. If omitted, a new buffer is created.
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		
		 Vimscript command to create the window. Default value is "30vnew".
		 Only used when {winid} is nil.
	**/
	@:optional
	extern public var command : Null<String>;

	/**
		
		 Title of the window. If a function, it accepts the buffer number of the
		 source buffer as its only argument and should return a string.
	**/
	@:optional
	extern public var title : Null<haxe.extern.EitherType<String, (bufnr:Int) -> Null<String>>>;

	/**
		
		 Window id to display the tree buffer in. If omitted, a new window is
		 created with {command}.
	**/
	@:optional
	extern public var winid : Null<Int>;

}