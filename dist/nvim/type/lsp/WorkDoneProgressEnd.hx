package nvim.type.lsp;

@:structInit class WorkDoneProgressEnd {
	extern public var kind : String;

	/**
		
		Optional, a final message indicating to for example indicate the outcome
		of the operation.
	**/
	@:optional
	extern public var message : Null<String>;

}