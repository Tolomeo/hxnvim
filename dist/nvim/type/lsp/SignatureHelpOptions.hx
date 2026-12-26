package nvim.type.lsp;

/**
	Server Capabilities for a {@link SignatureHelpRequest}.
**/
@:structInit class SignatureHelpOptions {
	/**
		
		List of characters that re-trigger signature help.
		
		These trigger characters are only active when signature help is already showing. All trigger characters
		are also counted as re-trigger characters.
		
	**/
	@:optional
	extern public var retriggerCharacters : Null<lua.Table<Int, String>>;

	/**
		
		List of characters that trigger signature help automatically.
	**/
	@:optional
	extern public var triggerCharacters : Null<lua.Table<Int, String>>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}