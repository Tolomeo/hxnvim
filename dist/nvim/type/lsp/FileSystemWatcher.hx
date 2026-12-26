package nvim.type.lsp;

@:structInit class FileSystemWatcher {
	/**
		
		The glob pattern to watch. See {@link GlobPattern glob pattern} for more detail.
		
	**/
	extern public var globPattern : nvim.type.lsp.GlobPattern;

	/**
		
		The kind of events of interest. If omitted it defaults
		to WatchKind.Create | WatchKind.Change | WatchKind.Delete
		which is 7.
	**/
	@:optional
	extern public var kind : Null<nvim.type.lsp.WatchKind>;

}