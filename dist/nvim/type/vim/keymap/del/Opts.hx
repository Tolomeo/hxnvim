package nvim.type.vim.keymap.del;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Remove a mapping from the given buffer. `0` for current.
	**/
	extern public var buf : Null<Int>;

}