package nvim.type.vim.lsp.start;

@:structInit class Opts {
	@:optional
	extern private var _root_markers : Null<lua.Table<Int, haxe.extern.EitherType<String, lua.Table<Int, String>>>>;

	/**
		
		 Whether to attach the client to a buffer (default true).
		 If set to `false`, `reuse_client` and `bufnr` will be ignored.
	**/
	@:optional
	extern public var attach : Null<Bool>;

	/**
		
		 Buffer handle to attach to if starting or re-using a client (0 for current).
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		 @inlinedoc
		
		 Predicate used to decide if a client should be re-used. Used on all
		 running clients. The default implementation re-uses a client if it has the
		 same name and if the given workspace folders (or root_dir) are all included
		 in the client's workspace folders.
	**/
	@:optional
	extern public var reuse_client : Null<(client:nvim.type.vim.lsp.Client, config:nvim.type.vim.lsp.ClientConfig, bufnr:Int) -> Bool>;

	/**
		
		 Suppress error reporting if the LSP server fails to start (default false).
	**/
	@:optional
	extern public var silent : Null<Bool>;

}