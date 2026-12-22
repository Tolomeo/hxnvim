package nvim.vim;

@:native("vim.text") extern class Text {
	/**
		 Run diff on strings {a} and {b}. Any indices returned by this function,
		 either directly or via callback arguments, are 1-based.
		
		 Examples:
		
		 ```lua
		 vim.text.diff('a\n', 'b\nc\n')
		 -- =>
		 -- @@ -1 +1,2 @@
		 -- -a
		 -- +b
		 -- +c
		
		 vim.text.diff('a\n', 'b\nc\n', {result_type = 'indices'})
		 -- =>
		 -- {
		 --   {1, 1, 1, 2}
		 -- }
		 ```
		
		@*param* `a` — First string to compare
		
		@*param* `b` — Second string to compare
		
		@*return* — See {opts.result_type}. `nil` if {opts.on_hunk} is given.
	**/
	static function diff(___:haxe.Rest<Dynamic>):Null<haxe.extern.EitherType<String, lua.Table<Int, lua.Table<Int, Int>>>>;

	@:native("hexdecode")
	private static function __hexdecode(enc:String):nvim.helper.Multireturn<Null<String>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Hex decode a string.
		
		@*param* `enc` — String to decode
		
		@*return* — : Decoded string
		
		@*return* — : Error message, if any
	**/
	inline static function hexdecode(enc:String):nvim.helper.Multireturn.Return2<Null<String>, Null<String>> {
		return __hexdecode(enc);
	}

	/**
		 Hex encode a string.
		
		@*param* `str` — String to encode
		
		@*return* — : Hex encoded string
	**/
	static function hexencode(str:String):String;

	@:native("indent")
	private static function __indent(size:Int, text:String, ?opts:{ @:optional
	var expandtab : Null<Int>; }):nvim.helper.Multireturn<String, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sets the indent (i.e. the common leading whitespace) of non-empty lines in `text` to `size`
		 spaces/tabs.
		
		 Indent is calculated by number of consecutive indent chars.
		 - The first indented, non-empty line decides the indent char (space/tab):
		   - `SPC SPC TAB …` = two-space indent.
		   - `TAB SPC …` = one-tab indent.
		 - Set `opts.expandtab` to treat tabs as spaces.
		
		 To "dedent" (remove the common indent), pass `size=0`:
		 ```lua
		 vim.print(vim.text.indent(0, ' a\n  b\n'))
		 ```
		
		 To adjust relative-to an existing indent, call indent() twice:
		 ```lua
		 local indented, old_indent = vim.text.indent(0, ' a\n b\n')
		 indented = vim.text.indent(old_indent + 2, indented)
		 vim.print(indented)
		 ```
		
		 To ignore the final, blank line when calculating the indent, use gsub() before calling indent():
		 ```lua
		 local text = '  a\n  b\n '
		 vim.print(vim.text.indent(0, (text:gsub('\n[\t ]+\n?$', '\n'))))
		 ```
		
		@*param* `size` — Number of spaces.
		
		@*param* `text` — Text to indent.
		
		@*return* — Indented text.
		
		@*return* — Indent size _before_ modification.
	**/
	inline static function indent(size:Int, text:String, ?opts:{ @:optional
	var expandtab : Null<Int>; }):nvim.helper.Multireturn.Return2<String, Int> {
		final opts:nvim.helper.Native.LuaObject<{ @:optional
var expandtab : Null<Int>; }> = opts;
		return __indent(size, text, opts);
	}

}