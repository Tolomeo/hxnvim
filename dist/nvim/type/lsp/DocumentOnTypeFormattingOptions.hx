package nvim.type.lsp;

/**
	Provider options for a {@link DocumentOnTypeFormattingRequest}.
**/
@:structInit class DocumentOnTypeFormattingOptions {
	/**
		
		A character on which formatting should be triggered, like `{`.
	**/
	extern public var firstTriggerCharacter : String;

	/**
		
		More trigger characters.
	**/
	@:optional
	extern public var moreTriggerCharacter : Null<lua.Table<Int, String>>;

}