package nvim.type.lsp;

/**
	A generic resource operation.
**/
@:structInit class ResourceOperation {
	/**
		
		An optional annotation identifier describing the operation.
		
	**/
	@:optional
	extern public var annotationId : Null<nvim.type.lsp.ChangeAnnotationIdentifier>;

	/**
		
		The resource operation kind.
	**/
	extern public var kind : String;

}