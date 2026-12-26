package nvim.type.lsp;

/**
	Represents a diagnostic, such as a compiler error or warning. Diagnostic objects
	are only valid in the scope of a resource.
**/
@:structInit class Diagnostic {
	/**
		
		The diagnostic's code, which usually appear in the user interface.
	**/
	@:optional
	extern public var code : Null<haxe.extern.EitherType<String, Int>>;

	/**
		
		An optional property to describe the error code.
		Requires the code field (above) to be present/not null.
		
	**/
	@:optional
	extern public var codeDescription : Null<nvim.type.lsp.CodeDescription>;

	/**
		
		A data entry field that is preserved between a `textDocument/publishDiagnostics`
		notification and `textDocument/codeAction` request.
		
	**/
	@:optional
	extern public var data : Null<nvim.type.lsp.LSPAny>;

	/**
		
		The diagnostic's message. It usually appears in the user interface
	**/
	extern public var message : String;

	/**
		
		The range at which the message applies
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		An array of related diagnostic information, e.g. when symbol-names within
		a scope collide all definitions can be marked via this property.
	**/
	@:optional
	extern public var relatedInformation : Null<lua.Table<Int, nvim.type.lsp.DiagnosticRelatedInformation>>;

	/**
		
		The diagnostic's severity. To avoid interpretation mismatches when a
		server is used with different clients it is highly recommended that servers
		always provide a severity value.
	**/
	@:optional
	extern public var severity : Null<nvim.type.lsp.DiagnosticSeverity>;

	/**
		
		A human-readable string describing the source of this
		diagnostic, e.g. 'typescript' or 'super lint'. It usually
		appears in the user interface.
	**/
	@:optional
	extern public var source : Null<String>;

	/**
		
		Additional metadata about the diagnostic.
		
	**/
	@:optional
	extern public var tags : Null<lua.Table<Int, nvim.type.lsp.DiagnosticTag>>;

}