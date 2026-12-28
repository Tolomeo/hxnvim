package nvim.type.vim.lsp.codelens;

@:structInit class Provider {
	extern public var active : lua.Table<Int, nvim.type.vim.lsp.codelens.Provider>;

	extern public var all : lua.Table<nvim.type.vim.lsp.capability.Name, nvim.type.vim.lsp.Capability>;

	/**
		
		 The augroup owned by this instance, which will be cleared upon destruction.
	**/
	extern public var augroup : Int;

	/**
		 Automatically request with debouncing, used as callbacks in autocmd events.
	**/
	extern private function automatic_request():Dynamic;

	/**
		
		 Buffer number it associated with.
	**/
	extern public var bufnr : Int;

	/**
		
		 Index In the form of client_id -> client_state
	**/
	extern public var client_state : Null<lua.Table<Int, nvim.type.vim.lsp.codelens.ClientState>>;

	extern private function destroy():Dynamic;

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
	private extern function __handler(?err:nvim.type.lsp.ResponseError, ?result:lua.Table<Int, nvim.type.lsp.CodeLens>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 `lsp.Handler` for `textDocument/codeLens`.
	**/
	inline private function handler(?err:nvim.type.lsp.ResponseError, ?result:Array<nvim.type.lsp.CodeLens>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaArray<nvim.type.lsp.CodeLens> = result;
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

	extern public var name : String;

	@:native("new")
	extern private function new_(bufnr:Int):nvim.type.vim.lsp.codelens.Provider;

	extern private function on_attach(client_id:Int):Dynamic;

	extern private function on_detach(client_id:Int):Dynamic;

	extern private function on_win(toprow:Int, botrow:Int):Dynamic;

	extern private function refresh(client_id:Int, on_response:haxe.Constraints.Function):Dynamic;

	extern private function request(?client_id:Int, ?on_response:haxe.Constraints.Function):Dynamic;

	extern private function reset_timer():Dynamic;

	@:native("resolve")
	private extern function __resolve(client:nvim.type.vim.lsp.Client, unresolved_lens:nvim.type.lsp.CodeLens):Dynamic;

	inline private function resolve(client:nvim.type.vim.lsp.Client, unresolved_lens:nvim.type.lsp.CodeLens):Dynamic {
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		final unresolved_lens:nvim.helper.Native.LuaObject<nvim.type.lsp.CodeLens> = unresolved_lens;
		return __resolve(client, unresolved_lens);
	}

	/**
		
		 Last version of codelens applied to this line.
		
		 Index In the form of row -> true?
	**/
	extern public var row_version : lua.Table<Int, Int>;

	/**
		
		 Timer for debouncing automatic requests.
		
	**/
	extern public var timer : Null<nvim.type.uv.UvTimerT>;

	/**
		
		 `TextDocument` version current state corresponds to.
	**/
	extern public var version : Null<Int>;

}