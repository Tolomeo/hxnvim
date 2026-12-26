package nvim.type.lsp;

/**
	Represents a related message and source code location for a diagnostic. This should be
	used to point to code locations that cause or related to a diagnostics, e.g when duplicating
	a symbol in a scope.
**/
@:structInit class DiagnosticRelatedInformation {
	/**
		
		The location of this related diagnostic information.
	**/
	extern public var location : nvim.type.lsp.Location;

	/**
		
		The message of this related diagnostic information.
	**/
	extern public var message : String;

}