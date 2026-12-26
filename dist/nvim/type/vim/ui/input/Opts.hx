package nvim.type.vim.ui.input;

@:structInit class Opts {
	/**
		
		Specifies type of completion supported
		for input. Supported types are the same
		that can be supplied to a user-defined
		command using the "-complete=" argument.
		See |:command-completion|
	**/
	@:optional
	extern public var completion : Null<String>;

	/**
		
		Default reply to the input
	**/
	@:optional
	@:native("default")
	extern public var default_ : Null<String>;

	/**
		
		Function that will be used for highlighting
		user inputs.
	**/
	@:optional
	extern public var highlight : Null<haxe.Constraints.Function>;

	/**
		
		Text of the prompt
	**/
	@:optional
	extern public var prompt : Null<String>;

	/**
		
		Input scope, as in "This input is for something at cursor/line/etc scope".
		Can be used by `vim.ui.input` implementations to tweak behavior and presentation.
		For example, the input may adjust the floating window position: near the cursor if
		`cursor`, in window corner if `buffer` or `window`, etc.
	**/
	@:optional
	extern public var scope : Null<String>;

}