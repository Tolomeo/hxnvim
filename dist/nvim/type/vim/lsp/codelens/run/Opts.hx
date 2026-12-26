package nvim.type.vim.lsp.codelens.run;

/**
	 Optional parameters |kwargs|:
**/
@:structInit class Opts {
	/**
		
		 Client ID, or nil for all.
		 (default: all)
	**/
	@:optional
	extern public var client_id : Null<Int>;

}