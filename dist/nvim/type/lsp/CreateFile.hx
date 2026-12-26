package nvim.type.lsp;

/**
	Create file operation.
**/
@:structInit class CreateFile {
	/**
		
		An optional annotation identifier describing the operation.
		
	**/
	@:optional
	extern public var annotationId : Null<nvim.type.lsp.ChangeAnnotationIdentifier>;

	/**
		
		A create
	**/
	extern public var kind : String;

	/**
		
		Additional options
	**/
	@:optional
	extern public var options : Null<nvim.type.lsp.CreateFileOptions>;

	/**
		
		The resource to create.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

}