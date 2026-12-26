package nvim.type.lsp;

/**
	Registration options for a {@link ExecuteCommandRequest}.
**/
@:structInit class ExecuteCommandRegistrationOptions {
	/**
		
		The commands to be executed on the server
	**/
	extern public var commands : lua.Table<Int, String>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}