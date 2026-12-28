package nvim.type.vim.lsp.linked_editing_range;

@:structInit class LinkedEditor {
	extern public var active : lua.Table<Int, nvim.type.vim.lsp.linked_editing_range.LinkedEditor>;

	extern private function attach(client_id:Int):Dynamic;

	/**
		augroup for buffer events
	**/
	extern public var augroup : Int;

	extern public var bufnr : Int;

	extern public var client_states : lua.Table<Int, nvim.type.vim.lsp.linked_editing_range.State>;

	extern private function detach(client_id:Int):Dynamic;

	@:native("handler")
	private extern function __handler(?err:nvim.type.lsp.ResponseError, ?result:nvim.type.lsp.LinkedEditingRanges, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		|lsp-handler| for the `textDocument/linkedEditingRange` request. Sets marks for the given ranges
		(if present) and tracks which range the cursor is currently inside.
	**/
	inline private function handler(?err:nvim.type.lsp.ResponseError, ?result:nvim.type.lsp.LinkedEditingRanges, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaObject<nvim.type.lsp.LinkedEditingRanges> = result;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __handler(err, result, ctx);
	}

	/**
		Construct a new LinkedEditor for the buffer.
	**/
	@:luaDotMethod
	@:native("new")
	extern private function new_(buf:Int):nvim.type.vim.lsp.linked_editing_range.LinkedEditor;

	/**
		Refreshes the linked editing ranges by issuing a new request.
	**/
	extern private function refresh():Dynamic;

}