package nvim.vim;

@:native("vim.json") extern class Json {
	@:native("decode")
	private static function __decode(str:String, ?opts:nvim.type.vim.json.decode.Opts):Any;

	/**
		 Decodes (or "unpacks") stringified JSON to a Lua object.
		
		 - Decodes JSON "null" as |vim.NIL| (controllable by {opts}, see below).
		 - Decodes empty object as |vim.empty_dict()|.
		 - Decodes empty array as `{}` (empty Lua table).
		
		 Example:
		
		 ```lua
		 vim.print(vim.json.decode('{"bar":[],"foo":{},"zub":null}'))
		 -- { bar = {}, foo = vim.empty_dict(), zub = vim.NIL }
		 ```
		
		@*param* `str` — Stringified JSON data.
	**/
	inline static function decode(str:String, ?opts:nvim.type.vim.json.decode.Opts):Any {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.json.decode.Opts> = opts;
		return __decode(str, opts);
	}

	@:native("encode")
	private static function __encode(obj:Any, ?opts:nvim.type.vim.json.encode.Opts):String;

	/**
		 Encodes (or "packs") a Lua object to stringified JSON.
		
		 Example: Implement a basic 'formatexpr' for JSON, so |gq| with a motion formats JSON in
		 a buffer. (The motion must operate on a valid JSON object.)
		
		 ```lua
		 function _G.fmt_json()
		   local indent = vim.bo.expandtab and (' '):rep(vim.o.shiftwidth) or '\t'
		   local lines = vim.api.nvim_buf_get_lines(0, vim.v.lnum - 1, vim.v.lnum + vim.v.count - 1, true)
		   local o = vim.json.decode(table.concat(lines, '\n'))
		   local stringified = vim.json.encode(o, { indent = indent, sort_keys = true })
		   lines = vim.split(stringified, '\n')
		   vim.api.nvim_buf_set_lines(0, vim.v.lnum - 1, vim.v.count, true, lines)
		 end
		 vim.o.formatexpr = 'v:lua.fmt_json()'
		 ```
	**/
	inline static function encode(obj:Any, ?opts:nvim.type.vim.json.encode.Opts):String {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.json.encode.Opts> = opts;
		return __encode(obj, opts);
	}

}