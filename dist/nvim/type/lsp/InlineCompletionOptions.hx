package nvim.type.lsp;

/**
	Inline completion options used during static registration.
	
**/
@:structInit class InlineCompletionOptions {
	@:optional
	extern public var workDoneProgress : Null<Bool>;

}