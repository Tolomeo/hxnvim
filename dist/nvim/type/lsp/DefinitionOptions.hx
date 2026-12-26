package nvim.type.lsp;

/**
	Server Capabilities for a {@link DefinitionRequest}.
**/
@:structInit class DefinitionOptions {
	@:optional
	extern public var workDoneProgress : Null<Bool>;

}