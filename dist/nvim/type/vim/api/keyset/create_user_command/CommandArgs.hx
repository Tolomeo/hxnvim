package nvim.type.vim.api.keyset.create_user_command;

@:structInit class CommandArgs {
	/**
		
		 The args passed to the command, if any <args>
	**/
	extern public var args : String;

	/**
		
		 "true" if the command was executed with a ! modifier <bang>
	**/
	extern public var bang : Bool;

	/**
		
		 Any count supplied <count>
	**/
	extern public var count : Int;

	/**
		
		 The args split by unescaped whitespace
		 (when more than one argument is allowed), if any <f-args>
	**/
	extern public var fargs : lua.Table<Int, String>;

	/**
		
		 The starting line of the command range <line1>
	**/
	extern public var line1 : Int;

	/**
		
		 The final line of the command range <line2>
	**/
	extern public var line2 : Int;

	/**
		 Command modifiers, if any <mods>
	**/
	extern public var mods : String;

	/**
		Command name
	**/
	extern public var name : String;

	/**
		
		 Number of arguments |:command-nargs|
	**/
	extern public var nargs : String;

	/**
		
		 The number of items in the command range: 0, 1, or 2 <range>
	**/
	extern public var range : Int;

	/**
		 The optional register, if specified <reg>
	**/
	extern public var reg : String;

	/**
		
		 Command modifiers in a structured format. Has the same structure as the
		 "mods" key of |nvim_parse_cmd()|.
	**/
	extern public var smods : lua.Table.AnyTable;

}