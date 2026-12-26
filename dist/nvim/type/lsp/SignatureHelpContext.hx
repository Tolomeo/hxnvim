package nvim.type.lsp;

/**
	Additional information about the context in which a signature help request was triggered.
	
**/
@:structInit class SignatureHelpContext {
	/**
		
		The currently active `SignatureHelp`.
		
		The `activeSignatureHelp` has its `SignatureHelp.activeSignature` field updated based on
		the user navigating through available signatures.
	**/
	@:optional
	extern public var activeSignatureHelp : Null<nvim.type.lsp.SignatureHelp>;

	/**
		
		`true` if signature help was already showing when it was triggered.
		
		Retriggers occurs when the signature help is already active and can be caused by actions such as
		typing a trigger character, a cursor move, or document content changes.
	**/
	extern public var isRetrigger : Bool;

	/**
		
		Character that caused signature help to be triggered.
		
		This is undefined when `triggerKind !== SignatureHelpTriggerKind.TriggerCharacter`
	**/
	@:optional
	extern public var triggerCharacter : Null<String>;

	/**
		
		Action that caused signature help to be triggered.
	**/
	extern public var triggerKind : nvim.type.lsp.SignatureHelpTriggerKind;

}