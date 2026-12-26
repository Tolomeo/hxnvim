package nvim.type.difftool;

@:structInit class Opt {
	/**
		
		 List of file patterns to ignore (for example: `'.git', '*.log'`)
		 (default: `{}`)
	**/
	extern public var ignore : lua.Table<Int, String>;

	/**
		 @inlinedoc
		
		 Diff method to use
		 (default: `auto`)
	**/
	extern public var method : String;

	/**
		Controls rename detection
	**/
	extern public var rename : lua.Table.AnyTable;

}