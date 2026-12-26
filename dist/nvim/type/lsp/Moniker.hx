package nvim.type.lsp;

/**
	Moniker definition to match LSIF 0.5 moniker definition.
	
**/
@:structInit class Moniker {
	/**
		
		The identifier of the moniker. The value is opaque in LSIF however
		schema owners are allowed to define the structure if they want.
	**/
	extern public var identifier : String;

	/**
		
		The moniker kind if known.
	**/
	@:optional
	extern public var kind : Null<nvim.type.lsp.MonikerKind>;

	/**
		
		The scheme of the moniker. For example tsc or .Net
	**/
	extern public var scheme : String;

	/**
		
		The scope in which the moniker is unique
	**/
	extern public var unique : nvim.type.lsp.UniquenessLevel;

}