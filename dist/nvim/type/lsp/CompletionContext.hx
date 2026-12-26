package nvim.type.lsp;

/**
	Contains additional information about the context in which a completion request is triggered.
**/
@:structInit class CompletionContext {
	/**
		
		The trigger character (a single character) that has trigger code complete.
		Is undefined if `triggerKind !== CompletionTriggerKind.TriggerCharacter`
	**/
	@:optional
	extern public var triggerCharacter : Null<String>;

	/**
		
		How the completion was triggered.
	**/
	extern public var triggerKind : nvim.type.lsp.CompletionTriggerKind;

}