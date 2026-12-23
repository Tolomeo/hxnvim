package nvim.vim.lsp;

@:native("vim.lsp.log") extern class Log {
	@:native("_from_lsp_level")
	private static function ___from_lsp_level(message_type:nvim.type.lsp.MessageType):Int;

	/**
		 Convert LSP MessageType to vim.log.levels
		
		
		```lua
		-- The message type
		message_type:
		    | 1 -- Error
		    | 2 -- Warning
		    | 3 -- Info
		    | 4 -- Log
		    | 5 -- Debug
		```
	**/
	inline static function _from_lsp_level(message_type:nvim.type.lsp.MessageType):Int {
		final message_type:nvim.helper.Native.LuaObject<nvim.type.lsp.MessageType> = message_type;
		return ___from_lsp_level(message_type);
	}

	static function _set_filename(s:String):Dynamic;

	/**
		 @nodoc
	**/
	static function debug(___:haxe.Rest<Any>):Null<Bool>;

	/**
		 @nodoc
	**/
	static function error(___:haxe.Rest<Any>):Null<Bool>;

	/**
		 Returns the log filename.
		
		@*return* `log` — filename
	**/
	static function get_filename():String;

	/**
		 Gets the current log level.
		
		@*return* `current` — log level
	**/
	static function get_level():Int;

	/**
		 @nodoc
	**/
	static function info(___:haxe.Rest<Any>):Null<Bool>;

	/**
		 Log level dictionary with reverse lookup as well.
		
		 Can be used to lookup the number from the name or the name from the number.
		 Levels by name: "TRACE", "DEBUG", "INFO", "WARN", "ERROR", "OFF"
		 Level numbers begin with "TRACE" at 0
		 @nodoc
	**/
	static var levels : haxe.extern.EitherType<lua.Table<Int, String>, lua.Table<String, Int>>;

	/**
		 Sets the formatting function used to format logs. If the formatting function returns nil, the entry won't
		 be written to the log file.
		
		@*param* `handle` — Function to apply to log entries. The default will log the level,
		
		date, source and line number of the caller, followed by the arguments.
	**/
	static function set_format_func(handle:(level:String, ___:haxe.Rest<Any>) -> Null<String>):Dynamic;

	/**
		 Sets the current log level.
		
		@*param* `level` — One of |vim.log.levels|
	**/
	static function set_level(level:haxe.extern.EitherType<String, Int>):Dynamic;

	/**
		 Checks whether the level is sufficient for logging.
		
		@*param* `level` — log level
		
		@*return* — : true if would log, false if not
	**/
	@:deprecated
	static function should_log(level:Int):Bool;

	/**
		 @nodoc
	**/
	static function trace(___:haxe.Rest<Any>):Null<Bool>;

	/**
		 @nodoc
	**/
	static function warn(___:haxe.Rest<Any>):Null<Bool>;

}