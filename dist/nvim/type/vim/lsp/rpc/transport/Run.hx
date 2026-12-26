package nvim.type.vim.lsp.rpc.transport;

@:structInit class Run {
	@:native("is_closing")
	@:luaDotMethod
	private extern function __is_closing(self:nvim.type.vim.lsp.rpc.Transport):Bool;

	inline public function is_closing(self:nvim.type.vim.lsp.rpc.Transport):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.Transport> = self;
		return __is_closing(self);
	}

	@:luaDotMethod
	@:native("new")
	extern public function new_():nvim.type.vim.lsp.rpc.transport.Run;

	@:optional
	extern public var sysobj : Null<nvim.type.vim.SystemObj>;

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