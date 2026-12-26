package nvim.type.lsp;

/**
	Diagnostic registration options.
	
**/
@:structInit class DiagnosticRegistrationOptions {
	/**
		
		A document selector to identify the scope of the registration. If set to null
		the document selector provided on the client side will be used.
	**/
	extern public var documentSelector : haxe.extern.EitherType<nvim.type.lsp.DocumentSelector, nvim.type.lsp.Null>;

	/**
		
		The id used to register the request. The id can be used to deregister
		the request again. See also Registration#id.
	**/
	@:optional
	extern public var id : Null<String>;

	/**
		
		An optional identifier under which the diagnostics are
		managed by the client.
	**/
	@:optional
	extern public var identifier : Null<String>;

	/**
		
		Whether the language has inter file dependencies meaning that
		editing code in one file can result in a different diagnostic
		set in another file. Inter file dependencies are common for
		most programming languages and typically uncommon for linters.
	**/
	extern public var interFileDependencies : Bool;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

	/**
		
		The server provides support for workspace diagnostics as well.
	**/
	extern public var workspaceDiagnostics : Bool;

}