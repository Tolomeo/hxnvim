package nvim.type.lsp;

/**
	Additional information that describes document changes.
	
**/
@:structInit class ChangeAnnotation {
	/**
		
		A human-readable string which is rendered less prominent in
		the user interface.
	**/
	@:optional
	extern public var description : Null<String>;

	/**
		
		A human-readable string describing the actual change. The string
		is rendered prominent in the user interface.
	**/
	extern public var label : String;

	/**
		
		A flag which indicates that user confirmation is needed
		before applying the change.
	**/
	@:optional
	extern public var needsConfirmation : Null<Bool>;

}