package nvim.type.lsp;

/**
	Represents a color range from a document.
**/
@:structInit class ColorInformation {
	/**
		
		The actual color value for this color range.
	**/
	extern public var color : nvim.type.lsp.Color;

	/**
		
		The range in the document where this color appears.
	**/
	extern public var range : nvim.type.lsp.Range;

}