package nvim.type;

/**
	 @nodoc
**/
@:structInit class STTokenRangeInspect {
	extern public var client_id : Int;

	/**
		end column 0-based
	**/
	extern public var end_col : Int;

	/**
		end line number 0-based
	**/
	extern public var end_line : Int;

	/**
		line number 0-based
	**/
	extern public var line : Int;

	/**
		whether this token has had extmarks applied
	**/
	extern public var marked : Bool;

	/**
		token modifiers as a set. E.g., { static = true, readonly = true }
	**/
	extern public var modifiers : lua.Table<String, Bool>;

	/**
		start column 0-based
	**/
	extern public var start_col : Int;

	/**
		token type as string
	**/
	extern public var type : String;

}