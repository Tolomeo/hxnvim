package nvim.type.lsp;

/**
	Matching options for the file operation pattern.
	
**/
@:structInit class FileOperationPatternOptions {
	/**
		
		The pattern should be matched ignoring casing.
	**/
	@:optional
	extern public var ignoreCase : Null<Bool>;

}