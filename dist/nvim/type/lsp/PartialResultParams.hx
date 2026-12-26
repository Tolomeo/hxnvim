package nvim.type.lsp;

@:structInit class PartialResultParams {
	/**
		
		An optional token that a server can use to report partial results (e.g. streaming) to
		the client.
	**/
	@:optional
	extern public var partialResultToken : Null<nvim.type.lsp.ProgressToken>;

}