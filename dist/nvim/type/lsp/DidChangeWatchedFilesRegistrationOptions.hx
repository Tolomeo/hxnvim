package nvim.type.lsp;

/**
	Describe options to be used when registered for text document change events.
**/
@:structInit class DidChangeWatchedFilesRegistrationOptions {
	/**
		
		The watchers to register.
	**/
	extern public var watchers : lua.Table<Int, nvim.type.lsp.FileSystemWatcher>;

}