package nvim.type.lsp;

/**
	Structure to capture a description for an error code.
	
**/
@:structInit class CodeDescription {
	/**
		
		An URI to open with more information about the diagnostic error.
	**/
	extern public var href : nvim.type.lsp.URI;

}