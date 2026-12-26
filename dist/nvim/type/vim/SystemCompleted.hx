package nvim.type.vim;

@:structInit class SystemCompleted {
	extern public var code : Int;

	extern public var signal : Int;

	/**
		`nil` if stderr is disabled or has a custom handler.
	**/
	@:optional
	extern public var stderr : Null<String>;

	/**
		`nil` if stdout is disabled or has a custom handler.
	**/
	@:optional
	extern public var stdout : Null<String>;

}