package nvim.type.vim.lpeg;

/**
	 @nodoc
**/
@:structInit class Locale {
	extern public var alnum : lua.UserData;

	extern public var alpha : lua.UserData;

	extern public var cntrl : lua.UserData;

	extern public var digit : lua.UserData;

	extern public var graph : lua.UserData;

	extern public var lower : lua.UserData;

	extern public var print : lua.UserData;

	extern public var punct : lua.UserData;

	extern public var space : lua.UserData;

	extern public var upper : lua.UserData;

	extern public var xdigit : lua.UserData;

}