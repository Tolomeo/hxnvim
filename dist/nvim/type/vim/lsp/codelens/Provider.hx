package nvim.type.vim.lsp.codelens;

@:structInit class Provider {
	extern public var active : lua.Table<Int, nvim.type.vim.lsp.codelens.Provider>;

	extern public var all : lua.Table<nvim.type.vim.lsp.capability.Name, nvim.type.vim.lsp.Capability>;

	/**
		
		 The augroup owned by this instance, which will be cleared upon destruction.
	**/
	extern public var augroup : Int;

	@:native("automatic_request")
	private extern function __automatic_request(self:nvim.type.vim.lsp.codelens.Provider):Dynamic;

	/**
		 Automatically request with debouncing, used as callbacks in autocmd events.
	**/
	inline private function automatic_request(self:nvim.type.vim.lsp.codelens.Provider):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		return __automatic_request(self);
	}

	/**
		
		 Buffer number it associated with.
	**/
	extern public var bufnr : Int;

	/**
		
		 Index In the form of client_id -> client_state
	**/
	@:optional
	extern public var client_state : Null<lua.Table<Int, nvim.type.vim.lsp.codelens.ClientState>>;

	@:native("destroy")
	private extern function __destroy(self:nvim.type.vim.lsp.codelens.Provider):Dynamic;

	inline private function destroy(self:nvim.type.vim.lsp.codelens.Provider):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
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

	@:native("handler")
	private extern function __handler(self:nvim.type.vim.lsp.codelens.Provider, ?err:nvim.type.lsp.ResponseError, ?result:lua.Table<Int, nvim.type.lsp.CodeLens>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 `lsp.Handler` for `textDocument/codeLens`.
	**/
	inline private function handler(self:nvim.type.vim.lsp.codelens.Provider, ?err:nvim.type.lsp.ResponseError, ?result:Array<nvim.type.lsp.CodeLens>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaArray<nvim.type.lsp.CodeLens> = result;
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

	extern public var name : String;

	@:native("new")
	private extern function __new_(self:nvim.type.vim.lsp.codelens.Provider, bufnr:Int):nvim.type.vim.lsp.codelens.Provider;

	inline private function new_(self:nvim.type.vim.lsp.codelens.Provider, bufnr:Int):nvim.type.vim.lsp.codelens.Provider {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		return __new_(self, bufnr);
	}

	@:native("on_attach")
	private extern function __on_attach(self:nvim.type.vim.lsp.codelens.Provider, client_id:Int):Dynamic;

	inline private function on_attach(self:nvim.type.vim.lsp.codelens.Provider, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		return __on_attach(self, client_id);
	}

	@:native("on_detach")
	private extern function __on_detach(self:nvim.type.vim.lsp.codelens.Provider, client_id:Int):Dynamic;

	inline private function on_detach(self:nvim.type.vim.lsp.codelens.Provider, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		return __on_detach(self, client_id);
	}

	@:native("on_win")
	private extern function __on_win(self:nvim.type.vim.lsp.codelens.Provider, toprow:Int, botrow:Int):Dynamic;

	inline private function on_win(self:nvim.type.vim.lsp.codelens.Provider, toprow:Int, botrow:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		return __on_win(self, toprow, botrow);
	}

	@:native("refresh")
	private extern function __refresh(self:nvim.type.vim.lsp.codelens.Provider, client_id:Int, on_response:haxe.Constraints.Function):Dynamic;

	inline private function refresh(self:nvim.type.vim.lsp.codelens.Provider, client_id:Int, on_response:haxe.Constraints.Function):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		return __refresh(self, client_id, on_response);
	}

	@:native("request")
	private extern function __request(self:nvim.type.vim.lsp.codelens.Provider, ?client_id:Int, ?on_response:haxe.Constraints.Function):Dynamic;

	inline private function request(self:nvim.type.vim.lsp.codelens.Provider, ?client_id:Int, ?on_response:haxe.Constraints.Function):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		return __request(self, client_id, on_response);
	}

	@:native("reset_timer")
	private extern function __reset_timer(self:nvim.type.vim.lsp.codelens.Provider):Dynamic;

	inline private function reset_timer(self:nvim.type.vim.lsp.codelens.Provider):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		return __reset_timer(self);
	}

	@:native("resolve")
	private extern function __resolve(self:nvim.type.vim.lsp.codelens.Provider, client:nvim.type.vim.lsp.Client, unresolved_lens:nvim.type.lsp.CodeLens):Dynamic;

	inline private function resolve(self:nvim.type.vim.lsp.codelens.Provider, client:nvim.type.vim.lsp.Client, unresolved_lens:nvim.type.lsp.CodeLens):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.codelens.Provider> = self;
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		final unresolved_lens:nvim.helper.Native.LuaObject<nvim.type.lsp.CodeLens> = unresolved_lens;
		return __resolve(self, client, unresolved_lens);
	}

	/**
		
		 Last version of codelens applied to this line.
		
		 Index In the form of row -> true?
	**/
	extern public var row_version : lua.Table<Int, Int>;

	/**
		
		 Timer for debouncing automatic requests.
		
	**/
	@:optional
	extern public var timer : Null<nvim.type.uv.UvTimerT>;

	/**
		
		 `TextDocument` version current state corresponds to.
	**/
	@:optional
	extern public var version : Null<Int>;

}