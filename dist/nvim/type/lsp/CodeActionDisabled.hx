package nvim.type.lsp;

/**
	Captures why the code action is currently disabled.
	
**/
@:structInit class CodeActionDisabled {
	/**
		
		Human readable description of why the code action is currently disabled.
		
		This is displayed in the code actions UI.
	**/
	extern public var reason : String;

}