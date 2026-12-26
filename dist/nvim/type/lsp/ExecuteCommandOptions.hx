package nvim.type.lsp;

/**
	The server capabilities of a {@link ExecuteCommandRequest}.
**/
@:structInit class ExecuteCommandOptions {
	/**
		
		The commands to be executed on the server
	**/
	extern public var commands : lua.Table<Int, String>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}