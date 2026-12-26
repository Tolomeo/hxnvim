package nvim.type.lsp;

/**
	An unchanged document diagnostic report for a workspace diagnostic result.
	
**/
@:structInit class WorkspaceUnchangedDocumentDiagnosticReport {
	/**
		
		A document diagnostic report indicating
		no changes to the last result. A server can
		only return `unchanged` if result ids are
		provided.
	**/
	extern public var kind : String;

	/**
		
		A result id which will be sent on the next
		diagnostic request for the same document.
	**/
	extern public var resultId : String;

	/**
		
		The URI for which diagnostic information is reported.
	**/
	extern public var uri : nvim.type.lsp.DocumentUri;

	/**
		
		The version number for which the diagnostics are reported.
		If the document is not marked as open `null` can be provided.
	**/
	extern public var version : haxe.extern.EitherType<Int, nvim.type.lsp.Null>;

}