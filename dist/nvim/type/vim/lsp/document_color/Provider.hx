package nvim.type.vim.lsp.document_color;

@:structInit class Provider {
	extern public var active : lua.Table<Int, nvim.type.vim.lsp.document_color.Provider>;

	extern public var all : lua.Table<nvim.type.vim.lsp.capability.Name, nvim.type.vim.lsp.Capability>;

	/**
		
		 The augroup owned by this instance, which will be cleared upon destruction.
	**/
	extern public var augroup : Int;

	/**
		
		 Buffer number it associated with.
	**/
	extern public var bufnr : Int;

	@:native("clear")
	private extern function __clear(self:nvim.type.vim.lsp.document_color.Provider, client_id:Int):Dynamic;

	inline private function clear(self:nvim.type.vim.lsp.document_color.Provider, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.document_color.Provider> = self;
		return __clear(self, client_id);
	}

	extern public var client_state : lua.Table<Int, nvim.type.vim.lsp.document_color.ClientState>;

	@:native("destroy")
	private extern function __destroy(self:nvim.type.vim.lsp.Capability):Dynamic;

	inline public function destroy(self:nvim.type.vim.lsp.Capability):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Capability> = self;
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
	private extern function __handler(self:nvim.type.vim.lsp.document_color.Provider, ?err:nvim.type.lsp.ResponseError, ?result:lua.Table<Int, nvim.type.lsp.ColorInformation>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 |lsp-handler| for the `textDocument/documentColor` method.
	**/
	inline private function handler(self:nvim.type.vim.lsp.document_color.Provider, ?err:nvim.type.lsp.ResponseError, ?result:Array<nvim.type.lsp.ColorInformation>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.document_color.Provider> = self;
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaArray<nvim.type.lsp.ColorInformation> = result;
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
	private extern function __new_(self:nvim.type.vim.lsp.document_color.Provider, bufnr:Int):nvim.type.vim.lsp.document_color.Provider;

	inline private function new_(self:nvim.type.vim.lsp.document_color.Provider, bufnr:Int):nvim.type.vim.lsp.document_color.Provider {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.document_color.Provider> = self;
		return __new_(self, bufnr);
	}

	@:native("on_attach")
	private extern function __on_attach(self:nvim.type.vim.lsp.document_color.Provider, client_id:Int):Dynamic;

	inline private function on_attach(self:nvim.type.vim.lsp.document_color.Provider, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.document_color.Provider> = self;
		return __on_attach(self, client_id);
	}

	@:native("on_detach")
	private extern function __on_detach(self:nvim.type.vim.lsp.document_color.Provider, client_id:Int):Dynamic;

	inline private function on_detach(self:nvim.type.vim.lsp.document_color.Provider, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.document_color.Provider> = self;
		return __on_detach(self, client_id);
	}

	@:native("request")
	private extern function __request(self:nvim.type.vim.lsp.document_color.Provider, client_id:Int):Dynamic;

	inline private function request(self:nvim.type.vim.lsp.document_color.Provider, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.document_color.Provider> = self;
		return __request(self, client_id);
	}

}