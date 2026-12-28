package nvim.type.lsp;

/**
	The parameters of a {@link ExecuteCommandRequest}.
**/
@:structInit class ExecuteCommandParams {
	/**
		
		Arguments that the command should be invoked with.
	**/
	extern public var arguments : Null<lua.Table<Int, nvim.type.lsp.LSPAny>>;

	/**
		
		The identifier of the actual command handler.
	**/
	extern public var command : String;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}