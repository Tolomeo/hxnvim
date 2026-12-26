package nvim.type.lsp;

/**
	Location with only uri and does not include range.
	
**/
@:structInit class LocationUriOnly {
	extern public var uri : nvim.type.lsp.DocumentUri;

}