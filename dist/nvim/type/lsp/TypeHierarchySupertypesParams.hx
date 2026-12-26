package nvim.type.lsp;

/**
	The parameter of a `typeHierarchy/supertypes` request.
	
**/
@:structInit class TypeHierarchySupertypesParams {
	extern public var item : nvim.type.lsp.TypeHierarchyItem;

	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	@:optional
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}