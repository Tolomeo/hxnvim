package nvim.type.vim.lsp.inline_completion;

@:structInit class Completor {
	@:native("abort")
	private extern function __abort(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic;

	/**
		 Abort the current completion item and pending requests.
	**/
	inline private function abort(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __abort(self);
	}

	@:native("accept")
	private extern function __accept(self:nvim.type.vim.lsp.inline_completion.Completor, item:nvim.type.vim.lsp.inline_completion.Item):Dynamic;

	/**
		 Accept the current completion item to the buffer.
	**/
	inline private function accept(self:nvim.type.vim.lsp.inline_completion.Completor, item:nvim.type.vim.lsp.inline_completion.Item):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		final item:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Item> = item;
		return __accept(self, item);
	}

	extern public var active : lua.Table<Int, nvim.type.vim.lsp.inline_completion.Completor>;

	extern public var all : lua.Table<nvim.type.vim.lsp.capability.Name, nvim.type.vim.lsp.Capability>;

	/**
		
		 The augroup owned by this instance, which will be cleared upon destruction.
	**/
	extern public var augroup : Int;

	@:native("automatic_request")
	private extern function __automatic_request(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic;

	/**
		 Automatically request with debouncing, used as callbacks in autocmd events.
	**/
	inline private function automatic_request(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __automatic_request(self);
	}

	/**
		
		 Buffer number it associated with.
	**/
	extern public var bufnr : Int;

	extern public var client_state : lua.Table<Int, nvim.type.vim.lsp.inline_completion.ClientState>;

	@:native("count_items")
	private extern function __count_items(self:nvim.type.vim.lsp.inline_completion.Completor):Int;

	inline private function count_items(self:nvim.type.vim.lsp.inline_completion.Completor):Int {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __count_items(self);
	}

	/**
		Currently selected item
	**/
	@:optional
	extern public var current : Null<nvim.type.vim.lsp.inline_completion.Item>;

	@:native("destroy")
	private extern function __destroy(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic;

	inline private function destroy(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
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

	@:native("get_item")
	private extern function __get_item(self:nvim.type.vim.lsp.inline_completion.Completor, i:Int):nvim.helper.Multireturn<Null<Int>, Null<nvim.type.lsp.InlineCompletionItem>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline private function get_item(self:nvim.type.vim.lsp.inline_completion.Completor, i:Int):nvim.helper.Multireturn.Return2<Null<Int>, Null<nvim.type.lsp.InlineCompletionItem>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __get_item(self, i);
	}

	@:native("handler")
	private extern function __handler(self:nvim.type.vim.lsp.inline_completion.Completor, ?err:nvim.type.lsp.ResponseError, ?result:haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.InlineCompletionItem>, nvim.type.lsp.InlineCompletionList>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 `lsp.Handler` for `textDocument/inlineCompletion`.
	**/
	inline private function handler(self:nvim.type.vim.lsp.inline_completion.Completor, ?err:nvim.type.lsp.ResponseError, ?result:haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.InlineCompletionItem>, nvim.type.lsp.InlineCompletionList>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __handler(self, err, result, ctx);
	}

	@:native("hide")
	private extern function __hide(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic;

	/**
		 Hide the current completion item.
	**/
	inline private function hide(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __hide(self);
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
	private extern function __new_(self:nvim.type.vim.lsp.inline_completion.Completor, buf:Int):nvim.type.vim.lsp.inline_completion.Completor;

	inline private function new_(self:nvim.type.vim.lsp.inline_completion.Completor, buf:Int):nvim.type.vim.lsp.inline_completion.Completor {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __new_(self, buf);
	}

	@:native("on_attach")
	private extern function __on_attach(self:nvim.type.vim.lsp.Capability, client_id:Int):Dynamic;

	/**
		 Callback invoked when an LSP client attaches.
		 Use it to initialize per-client state (empty table, new namespaces, etc.),
		 or issue requests as needed.
	**/
	inline public function on_attach(self:nvim.type.vim.lsp.Capability, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Capability> = self;
		return __on_attach(self, client_id);
	}

	@:native("on_detach")
	private extern function __on_detach(self:nvim.type.vim.lsp.Capability, client_id:Int):Dynamic;

	/**
		 Callback invoked when an LSP client detaches.
		 Use it to clear per-client state (cached data, extmarks, etc.).
	**/
	inline public function on_detach(self:nvim.type.vim.lsp.Capability, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Capability> = self;
		return __on_detach(self, client_id);
	}

	@:native("request")
	private extern function __request(self:nvim.type.vim.lsp.inline_completion.Completor, kind:nvim.type.lsp.InlineCompletionTriggerKind):Dynamic;

	/**
		```lua
		-- Describes how an {@link InlineCompletionItemProvider inline completion provider} was triggered.
		-- 
		kind:
		    | 1 -- Invoked
		    | 2 -- Automatic
		```
	**/
	inline private function request(self:nvim.type.vim.lsp.inline_completion.Completor, kind:nvim.type.lsp.InlineCompletionTriggerKind):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		final kind:nvim.helper.Native.LuaObject<nvim.type.lsp.InlineCompletionTriggerKind> = kind;
		return __request(self, kind);
	}

	@:native("reset_timer")
	private extern function __reset_timer(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic;

	inline private function reset_timer(self:nvim.type.vim.lsp.inline_completion.Completor):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __reset_timer(self);
	}

	@:native("select")
	private extern function __select(self:nvim.type.vim.lsp.inline_completion.Completor, index:Int, ?show_index:Bool):Dynamic;

	/**
		 Select the {index}-th completion item.
	**/
	inline private function select(self:nvim.type.vim.lsp.inline_completion.Completor, index:Int, ?show_index:Bool):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __select(self, index, show_index);
	}

	@:native("show")
	private extern function __show(self:nvim.type.vim.lsp.inline_completion.Completor, ?hint:String):Dynamic;

	/**
		 Show or update the current completion item.
	**/
	inline private function show(self:nvim.type.vim.lsp.inline_completion.Completor, ?hint:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.inline_completion.Completor> = self;
		return __show(self, hint);
	}

	/**
		Timer for debouncing automatic requests
	**/
	@:optional
	extern public var timer : Null<nvim.type.uv.UvTimerT>;

}