package nvim.type.vim.lsp.client;

@:structInit class Progress {
	extern private var _idx_read : Int;

	extern private var _idx_write : Int;

	extern private var _items : lua.Table<Int, lua.Table.AnyTable>;

	extern private var _size : Int;

	@:native("clear")
	@:luaDotMethod
	private extern function __clear(self:nvim.type.vim.Ringbuf):Dynamic;

	/**
		 Clear all items
	**/
	inline public function clear(self:nvim.type.vim.Ringbuf):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Ringbuf> = self;
		return __clear(self);
	}

	@:native("peek")
	@:luaDotMethod
	private extern function __peek<T>(self:nvim.type.vim.Ringbuf):Null<T>;

	/**
		 Returns the first unread item without removing it
	**/
	inline public function peek<T>(self:nvim.type.vim.Ringbuf):Null<T> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Ringbuf> = self;
		return __peek(self);
	}

	extern public var pending : lua.Table<nvim.type.lsp.ProgressToken, nvim.type.lsp.LSPAny>;

	@:native("pop")
	@:luaDotMethod
	private extern function __pop<T>(self:nvim.type.vim.Ringbuf):Null<T>;

	/**
		 Removes and returns the first unread item
	**/
	inline public function pop<T>(self:nvim.type.vim.Ringbuf):Null<T> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Ringbuf> = self;
		return __pop(self);
	}

	@:native("push")
	@:luaDotMethod
	private extern function __push<T>(self:nvim.type.vim.Ringbuf, item:T):Dynamic;

	/**
		 Adds an item, overriding the oldest item if the buffer is full.
	**/
	inline public function push<T>(self:nvim.type.vim.Ringbuf, item:T):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.Ringbuf> = self;
		return __push(self, item);
	}

}