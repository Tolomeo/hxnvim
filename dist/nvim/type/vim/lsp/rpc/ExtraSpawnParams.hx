package nvim.type.vim.lsp.rpc;

/**
	 Additional context for the LSP server process.
**/
@:structInit class ExtraSpawnParams {
	/**
		Working directory for the LSP server process
	**/
	extern public var cwd : Null<String>;

	/**
		Detach the LSP server process from the current process
	**/
	extern public var detached : Null<Bool>;

	/**
		Additional environment variables for LSP server process. See |vim.system()|
	**/
	extern public var env : Null<lua.Table<String, String>>;

}