package nvim.type.lsp;

@:structInit class ClientFoldingRangeOptions {
	/**
		
		If set, the client signals that it supports setting collapsedText on
		folding ranges to display custom labels instead of the default text.
		
	**/
	@:optional
	extern public var collapsedText : Null<Bool>;

}