package nvim.type.lsp;

/**
	A filter to describe in which file operation requests or notifications
	the server is interested in receiving.
	
**/
@:structInit class FileOperationFilter {
	/**
		
		The actual file operation pattern.
	**/
	extern public var pattern : nvim.type.lsp.FileOperationPattern;

	/**
		
		A Uri scheme like `file` or `untitled`.
	**/
	@:optional
	extern public var scheme : Null<String>;

}