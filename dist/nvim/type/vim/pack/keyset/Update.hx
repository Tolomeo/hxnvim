package nvim.type.vim.pack.keyset;

@:structInit class Update {
	/**
		Whether to skip confirmation and make updates immediately. Default `false`.
	**/
	@:optional
	extern public var force : Null<Bool>;

	/**
		Whether to skip downloading new updates. Default: `false`.
	**/
	@:optional
	extern public var offline : Null<Bool>;

	/**
		
		 How to compute a new plugin revision. One of:
		   - "version" (default): use latest revision matching `version` from plugin specification.
		   - "lockfile": use revision from the lockfile. For reverting or performing controlled update.
	**/
	@:optional
	extern public var target : Null<String>;

}