package nvim.type.lsp;

/**
	Represents a reference to a command. Provides a title which
	will be used to represent a command in the UI and, optionally,
	an array of arguments which will be passed to the command handler
	function when invoked.
**/
@:structInit class Command {
	/**
		
		Arguments that the command handler should be
		invoked with.
	**/
	@:optional
	extern public var arguments : Null<lua.Table<Int, nvim.type.lsp.LSPAny>>;

	/**
		
		The identifier of the actual command handler.
	**/
	extern public var command : String;

	/**
		
		Title of the command, like `save`.
	**/
	extern public var title : String;

	/**
		
		An optional tooltip.
		
	**/
	@:optional
	extern public var tooltip : Null<String>;

}