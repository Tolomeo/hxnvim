package nvim.type.vim.fs.dir;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 How deep to traverse.
		 (default: `1`)
	**/
	@:optional
	extern public var depth : Null<Int>;

	/**
		
		 Follow symbolic links.
		 (default: `false`)
	**/
	@:optional
	extern public var follow : Null<Bool>;

	/**
		
		 Predicate to control traversal.
		 Return false to stop searching the current directory.
		 Only useful when depth > 1
		 Return an iterator over the items located in {path}
	**/
	@:optional
	extern public var skip : Null<(dir_name:String) -> Bool>;

}