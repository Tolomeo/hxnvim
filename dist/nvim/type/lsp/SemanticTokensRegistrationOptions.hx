package nvim.type.lsp;

@:structInit class SemanticTokensRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		Server supports providing semantic tokens for a full document.
	**/
	@:optional
	extern public var full : Null<haxe.extern.EitherType<Bool, nvim.type.lsp.SemanticTokensFullDelta>>;

	/**
		
		The id used to register the request. The id can be used to deregister
		the request again. See also Registration#id.
	**/
	@:optional
	extern public var id : Null<String>;

	/**
		
		The legend used by the server
	**/
	extern public var legend : nvim.type.lsp.SemanticTokensLegend;

	/**
		
		Server supports providing semantic tokens for a specific range
		of a document.
	**/
	@:optional
	extern public var range : Null<haxe.extern.EitherType<Bool, nvim.type.lsp._anonym1.Range>>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}