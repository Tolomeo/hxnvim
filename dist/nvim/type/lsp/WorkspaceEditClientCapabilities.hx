package nvim.type.lsp;

@:structInit class WorkspaceEditClientCapabilities {
	/**
		
		Whether the client in general supports change annotations on text edits,
		create file, rename file and delete file changes.
		
	**/
	@:optional
	extern public var changeAnnotationSupport : Null<nvim.type.lsp.ChangeAnnotationsSupportOptions>;

	/**
		
		The client supports versioned document changes in `WorkspaceEdit`s
	**/
	@:optional
	extern public var documentChanges : Null<Bool>;

	/**
		
		The failure handling strategy of a client if applying the workspace edit
		fails.
		
	**/
	@:optional
	extern public var failureHandling : Null<nvim.type.lsp.FailureHandlingKind>;

	/**
		
		Whether the client supports `WorkspaceEditMetadata` in `WorkspaceEdit`s.
		
	**/
	@:optional
	extern public var metadataSupport : Null<Bool>;

	/**
		
		Whether the client normalizes line endings to the client specific
		setting.
		If set to `true` the client will normalize line ending characters
		in a workspace edit to the client-specified new line
		character.
		
	**/
	@:optional
	extern public var normalizesLineEndings : Null<Bool>;

	/**
		
		The resource operations the client supports. Clients should at least
		support 'create', 'rename' and 'delete' files and folders.
		
	**/
	@:optional
	extern public var resourceOperations : Null<lua.Table<Int, nvim.type.lsp.ResourceOperationKind>>;

	/**
		
		Whether the client supports snippets as text edits.
		
	**/
	@:optional
	extern public var snippetEditSupport : Null<Bool>;

}