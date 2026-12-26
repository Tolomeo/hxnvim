package nvim.type.vim.lsp.rpc;

@:structInit class Transport {
	@:native("is_closing")
	@:luaDotMethod
	private extern function __is_closing(self:nvim.type.vim.lsp.rpc.Transport):Bool;

	inline public function is_closing(self:nvim.type.vim.lsp.rpc.Transport):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.Transport> = self;
		return __is_closing(self);
	}

	@:native("terminate")
	@:luaDotMethod
	private extern function __terminate(self:nvim.type.vim.lsp.rpc.Transport):Dynamic;

	inline public function terminate(self:nvim.type.vim.lsp.rpc.Transport):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.Transport> = self;
		return __terminate(self);
	}

	@:native("write")
	@:luaDotMethod
	private extern function __write(self:nvim.type.vim.lsp.rpc.Transport, msg:String):Dynamic;

	inline public function write(self:nvim.type.vim.lsp.rpc.Transport, msg:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.Transport> = self;
		return __write(self, msg);
	}

}