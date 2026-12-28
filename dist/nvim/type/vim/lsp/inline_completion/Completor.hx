package nvim.type.vim.lsp.inline_completion;

@:structInit class Completor {
	/**
		 Abort the current completion item and pending requests.
	**/
	extern private function abort():Dynamic;

	@:native("accept")
	private extern function __accept(item:nvim.type.vim.lsp.inline_completion.Item):Dynamic;

	/**
		 Accept the current completion item to the buffer.
	**/
	inline private function accept(item:nvim.type.vim.lsp.inline_completion.Item):Dynamic {
		final item:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Item> = item;
		return __accept(item);
	}

	extern public var active : lua.Table<Int, nvim.type.vim.lsp.inline_completion.Completor>;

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

	extern public var client_state : lua.Table<Int, nvim.type.vim.lsp.inline_completion.ClientState>;

	extern private function count_items():Int;

	/**
		Currently selected item
	**/
	extern public var current : Null<nvim.type.vim.lsp.inline_completion.Item>;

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

	@:native("get_item")
	private extern function __get_item(i:Int):nvim.helper.Multireturn<Null<Int>, Null<nvim.type.lsp.InlineCompletionItem>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline private function get_item(i:Int):nvim.helper.Multireturn.Return2<Null<Int>, Null<nvim.type.lsp.InlineCompletionItem>> {
		return __get_item(i);
	}

	@:native("handler")
	private extern function __handler(?err:nvim.type.lsp.ResponseError, ?result:haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.InlineCompletionItem>, nvim.type.lsp.InlineCompletionList>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 `lsp.Handler` for `textDocument/inlineCompletion`.
	**/
	inline private function handler(?err:nvim.type.lsp.ResponseError, ?result:haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.InlineCompletionItem>, nvim.type.lsp.InlineCompletionList>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __handler(err, result, ctx);
	}

	/**
		 Hide the current completion item.
	**/
	extern private function hide():Dynamic;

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
	extern private function new_(buf:Int):nvim.type.vim.lsp.inline_completion.Completor;

	/**
		 Callback invoked when an LSP client attaches.
		 Use it to initialize per-client state (empty table, new namespaces, etc.),
		 or issue requests as needed.
	**/
	extern public function on_attach(client_id:Int):Dynamic;

	/**
		 Callback invoked when an LSP client detaches.
		 Use it to clear per-client state (cached data, extmarks, etc.).
	**/
	extern public function on_detach(client_id:Int):Dynamic;

	@:native("request")
	private extern function __request(kind:nvim.type.lsp.InlineCompletionTriggerKind):Dynamic;

	/**
		```lua
		-- Describes how an {@link InlineCompletionItemProvider inline completion provider} was triggered.
		-- 
		kind:
		    | 1 -- Invoked
		    | 2 -- Automatic
		```
	**/
	inline private function request(kind:nvim.type.lsp.InlineCompletionTriggerKind):Dynamic {
		final kind:nvim.helper.Native.LuaObject<nvim.type.lsp.InlineCompletionTriggerKind> = kind;
		return __request(kind);
	}

	extern private function reset_timer():Dynamic;

	/**
		 Select the {index}-th completion item.
	**/
	extern private function select(index:Int, ?show_index:Bool):Dynamic;

	/**
		 Show or update the current completion item.
	**/
	extern private function show(?hint:String):Dynamic;

	/**
		Timer for debouncing automatic requests
	**/
	extern public var timer : Null<nvim.type.uv.UvTimerT>;

}