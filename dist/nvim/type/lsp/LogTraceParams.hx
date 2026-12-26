package nvim.type.lsp;

@:structInit class LogTraceParams {
	extern public var message : String;

	@:optional
	extern public var verbose : Null<String>;

}