package nvim.type.lsp;

/**
	Represents a color in RGBA space.
**/
@:structInit class Color {
	/**
		
		The alpha component of this color in the range [0-1].
	**/
	extern public var alpha : nvim.type.Decimal;

	/**
		
		The blue component of this color in the range [0-1].
	**/
	extern public var blue : nvim.type.Decimal;

	/**
		
		The green component of this color in the range [0-1].
	**/
	extern public var green : nvim.type.Decimal;

	/**
		
		The red component of this color in the range [0-1].
	**/
	extern public var red : nvim.type.Decimal;

}