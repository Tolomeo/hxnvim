package nvim.type.lsp;

/**
	Delete file operation
**/
@:structInit class DeleteFile {
	/**
		
		An optional annotation identifier describing the operation.
		
	**/
	@:optional
	extern public var annotationId : Null<nvim.type.lsp.ChangeAnnotationIdentifier>;

	/**
		
		A delete
	**/
	extern public var kind : String;

	/**
		
		Delete options.
	**/
	@:optional
	extern public var options : Null<nvim.type.lsp.DeleteFileOptions>;

	/**
		
		The file to delete.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

}