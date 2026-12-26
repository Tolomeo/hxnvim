package nvim.type.vim.tbl_contains;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 `value` is a function reference to be checked (default false)
	**/
	@:optional
	extern public var predicate : Null<Bool>;

}