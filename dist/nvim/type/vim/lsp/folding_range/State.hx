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

	@:native("destroy")
	private extern function __destroy(self:nvim.type.vim.lsp.folding_range.State):Dynamic;

	inline public function destroy(self:nvim.type.vim.lsp.folding_range.State):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		return __destroy(self);
	}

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

	@:native("evaluate")
	private extern function __evaluate(self:nvim.type.vim.lsp.folding_range.State):Dynamic;

	/**
		 Re-evaluate the cached foldinfo in the buffer.
	**/
	inline public function evaluate(self:nvim.type.vim.lsp.folding_range.State):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		return __evaluate(self);
	}

	@:native("foldclose")
	private extern function __foldclose(self:nvim.type.vim.lsp.folding_range.State, kind:nvim.type.lsp.FoldingRangeKind, winid:Int):Dynamic;

	/**
		```lua
		-- A set of predefined range kinds.
		kind:
		    | "comment" -- Comment
		    | "imports" -- Imports
		    | "region" -- Region
		```
	**/
	inline public function foldclose(self:nvim.type.vim.lsp.folding_range.State, kind:nvim.type.lsp.FoldingRangeKind, winid:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		final kind:nvim.helper.Native.LuaObject<nvim.type.lsp.FoldingRangeKind> = kind;
		return __foldclose(self, kind, winid);
	}

	@:native("handler")
	private extern function __handler(self:nvim.type.vim.lsp.folding_range.State, ?err:nvim.type.lsp.ResponseError, ?result:lua.Table<Int, nvim.type.lsp.FoldingRange>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		@*param* `ctx` — , config?: table
	**/
	inline public function handler(self:nvim.type.vim.lsp.folding_range.State, ?err:nvim.type.lsp.ResponseError, ?result:Array<nvim.type.lsp.FoldingRange>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaArray<nvim.type.lsp.FoldingRange> = result;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __handler(self, err, result, ctx);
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
	private extern function __multi_handler(self:nvim.type.vim.lsp.folding_range.State, results:lua.Table<Int, { @:optional
	var err : Null<nvim.type.lsp.ResponseError>; @:optional
	var result : Null<lua.Table<Int, nvim.type.lsp.FoldingRange>>; }>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	inline public function multi_handler(self:nvim.type.vim.lsp.folding_range.State, results:lua.Table<Int, { @:optional
	var err : Null<nvim.type.lsp.ResponseError>; @:optional
	var result : Null<lua.Table<Int, nvim.type.lsp.FoldingRange>>; }>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __multi_handler(self, results, ctx);
	}

	extern public var name : String;

	@:native("new")
	private extern function __new_(self:nvim.type.vim.lsp.folding_range.State, bufnr:Int):nvim.type.vim.lsp.folding_range.State;

	/**
		 Initialize `state` and event hooks, then request folding ranges.
	**/
	inline public function new_(self:nvim.type.vim.lsp.folding_range.State, bufnr:Int):nvim.type.vim.lsp.folding_range.State {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		return __new_(self, bufnr);
	}

	@:native("on_attach")
	private extern function __on_attach(self:nvim.type.vim.lsp.folding_range.State, client_id:Int):Dynamic;

	inline public function on_attach(self:nvim.type.vim.lsp.folding_range.State, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		return __on_attach(self, client_id);
	}

	@:native("on_detach")
	private extern function __on_detach(self:nvim.type.vim.lsp.folding_range.State, client_id:Int):Dynamic;

	inline public function on_detach(self:nvim.type.vim.lsp.folding_range.State, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		return __on_detach(self, client_id);
	}

	@:native("refresh")
	private extern function __refresh(self:nvim.type.vim.lsp.folding_range.State, ?client:nvim.type.vim.lsp.Client):Dynamic;

	/**
		 Request `textDocument/foldingRange` from the server.
		 `foldupdate()` is scheduled once after the request is completed.
		
		@*param* `client` — The client whose server supports `foldingRange`.
	**/
	inline public function refresh(self:nvim.type.vim.lsp.folding_range.State, ?client:nvim.type.vim.lsp.Client):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		return __refresh(self, client);
	}

	@:native("reset")
	private extern function __reset(self:nvim.type.vim.lsp.folding_range.State):Dynamic;

	inline public function reset(self:nvim.type.vim.lsp.folding_range.State):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.folding_range.State> = self;
		return __reset(self);
	}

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
	@:optional
	extern public var version : Null<Int>;

}