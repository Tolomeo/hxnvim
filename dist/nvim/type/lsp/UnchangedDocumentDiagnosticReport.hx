package nvim.type.lsp;

/**
	A diagnostic report indicating that the last returned
	report is still accurate.
	
**/
@:structInit class UnchangedDocumentDiagnosticReport {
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

}