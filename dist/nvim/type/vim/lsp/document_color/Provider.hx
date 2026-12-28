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

	extern private function clear(client_id:Int):Dynamic;

	extern public var client_state : lua.Table<Int, nvim.type.vim.lsp.document_color.ClientState>;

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

	@:native("handler")
	private extern function __handler(?err:nvim.type.lsp.ResponseError, ?result:lua.Table<Int, nvim.type.lsp.ColorInformation>, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		 |lsp-handler| for the `textDocument/documentColor` method.
	**/
	inline private function handler(?err:nvim.type.lsp.ResponseError, ?result:Array<nvim.type.lsp.ColorInformation>, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaArray<nvim.type.lsp.ColorInformation> = result;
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
	extern private function new_(bufnr:Int):nvim.type.vim.lsp.document_color.Provider;

	extern private function on_attach(client_id:Int):Dynamic;

	extern private function on_detach(client_id:Int):Dynamic;

	extern private function request(client_id:Int):Dynamic;

}