package nvim.type.vim.lsp.folding_range;

@:structInit class State {
	extern public var active : lua.Table<Int, nvim.type.vim.lsp.folding_range.State>;

	extern public var all : lua.Table<nvim.type.vim.lsp.capability.Name, nvim.type.vim.lsp.Capability>;

	/**
		
		 The augroup owned by this instance, which will be cleared upon destruction.
	**/
	extern public var augroup : Int;

	/**
		
		 Buffer number it associated with.
	**/
	extern public var bufnr : Int;

	/**
		
		 Never use this directly, `evaluate()` the cached foldinfo
		 then use on demand via `row_*` fields.
		
		 Index In the form of client_id -> ranges
	**/
	extern public var client_state : lua.Table<Int, lua.Table<Int, nvim.type.lsp.FoldingRange>>;

	extern public function destroy():Dynamic;

	@:native("enable")
	@:luaDotMethod
	private extern function __enable(name:nvim.type.vim.lsp.capability.Name, ?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter):Dynamic;

	/**
		```lua
		name:
		    | 'codelens'
		    | 'document_color'
		    | 'semantic_tokens'
		    | 'folding_range'
		    | 'linked_editing_range'
		    | 'inline_completion'
		```
	**/
	inline public function enable(name:nvim.type.vim.lsp.capability.Name, ?enable:Bool, ?filter:nvim.type.vim.lsp.capability.enable.Filter):Dynamic {
		final name:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.Name> = name;
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __enable(name, enable, filter);
	}

	/**
		 Re-evaluate the cached foldinfo in the buffer.
	**/
	extern public function evaluate():Dynamic;

	@:native("foldclose")
	private extern function __foldclose(kind:nvim.type.lsp.FoldingRangeKind, winid:Int):Dynamic;

	/**
		```lua
		-- A set of predefined range kinds.
		kind:
		    | "comment" -- Comment
		    | "imports" -- Imports
		    | "region" -- Region
		```
	**/
	inline public function foldclose(kind:nvim.type.lsp.FoldingRangeKind, winid:Int):Dynamic {
		final kind:nvim.helper.Native.LuaObject<nvim.type.lsp.FoldingRangeKind> = kind;
		return __foldclose(kind, winid);
	}

	@:native("handler")
	private extern function __handler(?err:nvim.type.lsp.ResponseError, ?result:lua.Table<Int, nvim.type.lsp.FoldingRange>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		@*param* `ctx` — , config?: table
	**/
	inline public function handler(?err:nvim.type.lsp.ResponseError, ?result:Array<nvim.type.lsp.FoldingRange>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaArray<nvim.type.lsp.FoldingRange> = result;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __handler(err, result, ctx);
	}

	@:native("is_enabled")
	@:luaDotMethod
	private extern function __is_enabled(name:nvim.type.vim.lsp.capability.Name, ?filter:nvim.type.vim.lsp.capability.enable.Filter):nvim.type.False;

	/**
		```lua
		name:
		    | 'codelens'
		    | 'document_color'
		    | 'semantic_tokens'
		    | 'folding_range'
		    | 'linked_editing_range'
		    | 'inline_completion'
		```
	**/
	inline public function is_enabled(name:nvim.type.vim.lsp.capability.Name, ?filter:nvim.type.vim.lsp.capability.enable.Filter):nvim.type.False {
		final name:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.Name> = name;
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.capability.enable.Filter> = filter;
		return __is_enabled(name, filter);
	}

	extern public var method : String;

	@:native("multi_handler")
	private extern function __multi_handler(results:lua.Table<Int, { @:optional
	var err : Null<nvim.type.lsp.ResponseError>; @:optional
	var result : Null<lua.Table<Int, nvim.type.lsp.FoldingRange>>; }>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	inline public function multi_handler(results:lua.Table<Int, { @:optional
	var err : Null<nvim.type.lsp.ResponseError>; @:optional
	var result : Null<lua.Table<Int, nvim.type.lsp.FoldingRange>>; }>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __multi_handler(results, ctx);
	}

	extern public var name : String;

	/**
		 Initialize `state` and event hooks, then request folding ranges.
	**/
	@:native("new")
	extern public function new_(bufnr:Int):nvim.type.vim.lsp.folding_range.State;

	extern public function on_attach(client_id:Int):Dynamic;

	extern public function on_detach(client_id:Int):Dynamic;

	@:native("refresh")
	private extern function __refresh(?client:nvim.type.vim.lsp.Client):Dynamic;

	/**
		 Request `textDocument/foldingRange` from the server.
		 `foldupdate()` is scheduled once after the request is completed.
		
		@*param* `client` — The client whose server supports `foldingRange`.
	**/
	inline public function refresh(?client:nvim.type.vim.lsp.Client):Dynamic {
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		return __refresh(client);
	}

	extern public function reset():Dynamic;

	/**
		>
	**/
	extern public var row_kinds : lua.Table<Int, lua.Table<nvim.type.lsp.FoldingRangeKind, Bool>>;

	/**
		
		 Index in the form of row -> [foldlevel, mark]
	**/
	extern public var row_level : lua.Table<Int, lua.Table.AnyTable>;

	/**
		
		 Index in the form of start_row -> collapsed_text
	**/
	extern public var row_text : lua.Table<Int, String>;

	/**
		
		 `TextDocument` version this `state` corresponds to.
	**/
	extern public var version : Null<Int>;

}