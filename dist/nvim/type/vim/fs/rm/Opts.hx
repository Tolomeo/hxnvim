package nvim.type.vim.fs.rm;

@:structInit class Opts {
	/**
		
		 Ignore nonexistent files and arguments.
	**/
	@:optional
	extern public var force : Null<Bool>;

	/**
		 @inlinedoc
		
		 Remove directory contents recursively.
	**/
	@:optional
	extern public var recursive : Null<Bool>;

}