package nvim.type.lsp;

/**
	Describes the currently selected completion item.
	
**/
@:structInit class SelectedCompletionInfo {
	/**
		
		The range that will be replaced if this completion item is accepted.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The text the range will be replaced with if this completion is accepted.
	**/
	extern public var text : String;

}