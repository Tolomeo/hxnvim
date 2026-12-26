package nvim.type.lsp;

/**
	Client capabilities specific to regular expressions.
	
**/
@:structInit class RegularExpressionsClientCapabilities {
	/**
		
		The engine's name.
	**/
	extern public var engine : nvim.type.lsp.RegularExpressionEngineKind;

	/**
		
		The engine's version.
	**/
	@:optional
	extern public var version : Null<String>;

}