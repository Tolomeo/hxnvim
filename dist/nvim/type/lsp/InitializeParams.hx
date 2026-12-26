package nvim.type.lsp;

/**
	The initialize parameters
**/
@:structInit class InitializeParams {
	/**
		
		The capabilities provided by the client (editor or tool)
	**/
	extern public var capabilities : nvim.type.lsp.ClientCapabilities;

	/**
		
		Information about the client
		
	**/
	@:optional
	extern public var clientInfo : Null<nvim.type.lsp.ClientInfo>;

	/**
		
		User provided initialization options.
	**/
	@:optional
	extern public var initializationOptions : Null<nvim.type.lsp.LSPAny>;

	/**
		
		The locale the client is currently showing the user interface
		in. This must not necessarily be the locale of the operating
		system.
		
		Uses IETF language tags as the value's syntax
		(See https://en.wikipedia.org/wiki/IETF_language_tag)
		
	**/
	@:optional
	extern public var locale : Null<String>;

	/**
		
		The process Id of the parent process that started
		the server.
		
		Is `null` if the process has not been started by another process.
		If the parent process is not alive then the server should exit.
	**/
	extern public var processId : haxe.extern.EitherType<Int, nvim.type.lsp.Null>;

	/**
		
		The rootPath of the workspace. Is null
		if no folder is open.
		
	**/
	@:optional
	extern public var rootPath : Null<haxe.extern.EitherType<String, nvim.type.lsp.Null>>;

	/**
		
		The rootUri of the workspace. Is null if no
		folder is open. If both `rootPath` and `rootUri` are set
		`rootUri` wins.
		
	**/
	extern public var rootUri : haxe.extern.EitherType<nvim.type.lsp.DocumentUri, nvim.type.lsp.Null>;

	/**
		
		The initial trace setting. If omitted trace is disabled ('off').
	**/
	@:optional
	extern public var trace : Null<nvim.type.lsp.TraceValue>;

	/**
		
		An optional token that a server can use to report work done progress.
	**/
	@:optional
	extern public var workDoneToken : Null<nvim.type.lsp.ProgressToken>;

}