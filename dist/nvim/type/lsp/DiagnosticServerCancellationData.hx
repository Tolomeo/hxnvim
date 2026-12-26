package nvim.type.lsp;

/**
	Cancellation data returned from a diagnostic request.
	
**/
@:structInit class DiagnosticServerCancellationData {
	extern public var retriggerRequest : Bool;

}