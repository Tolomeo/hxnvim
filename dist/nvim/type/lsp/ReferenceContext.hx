package nvim.type.lsp;

/**
	Value-object that contains additional information when
	requesting references.
**/
@:structInit class ReferenceContext {
	/**
		
		Include the declaration of the current symbol.
	**/
	extern public var includeDeclaration : Bool;

}