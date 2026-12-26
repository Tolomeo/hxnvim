package nvim.type.vim.trust;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 One of:
		   - `'allow'` to add a file to the trust database and trust it,
		   - `'deny'` to add a file to the trust database and deny it,
		   - `'remove'` to remove file from the trust database
	**/
	extern public var action : String;

	/**
		 Buffer number to update. Mutually exclusive with {path}.
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		
		 Path to a file to update. Mutually exclusive with {bufnr}.
	**/
	@:optional
	extern public var path : Null<String>;

}