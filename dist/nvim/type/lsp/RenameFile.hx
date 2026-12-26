package nvim.type.lsp;

/**
	Rename file operation
**/
@:structInit class RenameFile {
	/**
		
		An optional annotation identifier describing the operation.
		
	**/
	@:optional
	extern public var annotationId : Null<nvim.type.lsp.ChangeAnnotationIdentifier>;

	/**
		
		A rename
	**/
	extern public var kind : String;

	/**
		
		The new location.
	**/
	extern public var newUri : nvim.type.lsp.DocumentUri;

	/**
		
		The old (existing) location.
	**/
	extern public var oldUri : nvim.type.lsp.DocumentUri;

	/**
		
		Rename options.
	**/
	@:optional
	extern public var options : Null<nvim.type.lsp.RenameFileOptions>;

}