package nvim.type.vim.lsp;

/**
	 Abstract base class (not instantiable directly).
	 For each buffer that has at least one supported client attached,
	 exactly one instance of each concrete subclass is created.
	 That instance is destroyed once all supporting clients detach from the buffer.
**/
@:structInit class Capability {
	/**
		
		 Static field for retrieving the instance associated with a specific `bufnr`.
		
		 Index in the form of `bufnr` -> `capability`
	**/
	extern public var active : lua.Table<Int, nvim.type.vim.lsp.Capability>;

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
		
		 Per-client state data, scoped to the lifetime of the attached client.
	**/
	extern public var client_state : lua.Table<Int, lua.Table.AnyTable>;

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

	/**
		
		 Static field records the method this capability requires.
	**/
	extern public var method : haxe.extern.EitherType<nvim.type.vim.lsp.protocol.method.ClientToServer, nvim.type.vim.lsp.protocol.method.Registration>;

	/**
		
		 Static field as the identifier of the LSP capability it supports.
	**/
	extern public var name : nvim.type.vim.lsp.capability.Name;

	@:native("new")
	extern public function new_<T:(nvim.type.vim.lsp.Capability)>(self:T, bufnr:Int):T;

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

}