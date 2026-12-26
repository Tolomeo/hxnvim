package nvim.type.lsp;

/**
	Value-object describing what options formatting should use.
**/
@:structInit class FormattingOptions {
	/**
		
		Insert a newline character at the end of the file if one does not exist.
		
	**/
	@:optional
	extern public var insertFinalNewline : Null<Bool>;

	/**
		
		Prefer spaces over tabs.
	**/
	extern public var insertSpaces : Bool;

	/**
		
		Size of a tab in spaces.
	**/
	extern public var tabSize : nvim.type.Uinteger;

	/**
		
		Trim all newlines after the final newline at the end of the file.
		
	**/
	@:optional
	extern public var trimFinalNewlines : Null<Bool>;

	/**
		
		Trim trailing whitespace on a line.
		
	**/
	@:optional
	extern public var trimTrailingWhitespace : Null<Bool>;

}