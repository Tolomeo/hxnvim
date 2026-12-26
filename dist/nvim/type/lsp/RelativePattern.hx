package nvim.type.lsp;

/**
	A relative pattern is a helper to construct glob patterns that are matched
	relatively to a base URI. The common value for a `baseUri` is a workspace
	folder root, but it can be another absolute URI as well.
	
**/
@:structInit class RelativePattern {
	/**
		
		A workspace folder or a base URI to which this pattern will be matched
		against relatively.
	**/
	extern public var baseUri : haxe.extern.EitherType<nvim.type.lsp.URI, nvim.type.lsp.WorkspaceFolder>;

	/**
		
		The actual glob pattern;
	**/
	extern public var pattern : nvim.type.lsp.Pattern;

}