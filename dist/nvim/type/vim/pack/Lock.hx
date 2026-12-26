package nvim.type.vim.pack;

@:structInit class Lock {
	/**
		Map from plugin name to its lock data.
	**/
	extern public var plugins : lua.Table<String, nvim.type.vim.pack.LockData>;

}