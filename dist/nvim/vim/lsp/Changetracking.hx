package nvim.vim.lsp;

@:native("vim.lsp._changetracking") extern class Changetracking {
	/**
		 Sends didOpen/didClose/didSave to all client groups.
	**/
	static function _send_did_save(bufnr:Int):Dynamic;

	@:native("flush")
	private static function __flush(client:nvim.type.vim.lsp.Client, ?bufnr:Int):Dynamic;

	/**
		 Flushes any outstanding change notification.
	**/
	inline static function flush(client:nvim.type.vim.lsp.Client, ?bufnr:Int):Dynamic {
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		return __flush(client, bufnr);
	}

	@:native("init")
	private static function __init(client:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic;

	inline static function init(client:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic {
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		return __init(client, bufnr);
	}

	@:native("reset")
	private static function __reset(client:nvim.type.vim.lsp.Client):Dynamic;

	inline static function reset(client:nvim.type.vim.lsp.Client):Dynamic {
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		return __reset(client);
	}

	@:native("reset_buf")
	private static function __reset_buf(client:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic;

	inline static function reset_buf(client:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic {
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		return __reset_buf(client, bufnr);
	}

	static function send_changes(bufnr:Int, firstline:Int, lastline:Int, new_lastline:Int):Dynamic;

}