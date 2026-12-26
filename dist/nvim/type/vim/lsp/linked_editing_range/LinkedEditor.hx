package nvim.type.vim.lsp.linked_editing_range;

@:structInit class LinkedEditor {
	extern public var active : lua.Table<Int, nvim.type.vim.lsp.linked_editing_range.LinkedEditor>;

	@:native("attach")
	private extern function __attach(self:nvim.type.vim.lsp.linked_editing_range.LinkedEditor, client_id:Int):Dynamic;

	inline private function attach(self:nvim.type.vim.lsp.linked_editing_range.LinkedEditor, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.linked_editing_range.LinkedEditor> = self;
		return __attach(self, client_id);
	}

	/**
		augroup for buffer events
	**/
	extern public var augroup : Int;

	extern public var bufnr : Int;

	extern public var client_states : lua.Table<Int, nvim.type.vim.lsp.linked_editing_range.State>;

	@:native("detach")
	private extern function __detach(self:nvim.type.vim.lsp.linked_editing_range.LinkedEditor, client_id:Int):Dynamic;

	inline private function detach(self:nvim.type.vim.lsp.linked_editing_range.LinkedEditor, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.linked_editing_range.LinkedEditor> = self;
		return __detach(self, client_id);
	}

	@:native("handler")
	private extern function __handler(self:nvim.type.vim.lsp.linked_editing_range.LinkedEditor, ?err:nvim.type.lsp.ResponseError, ?result:nvim.type.lsp.LinkedEditingRanges, ctx:nvim.type.lsp.HandlerContext):Dynamic;

	/**
		|lsp-handler| for the `textDocument/linkedEditingRange` request. Sets marks for the given ranges
		(if present) and tracks which range the cursor is currently inside.
	**/
	inline private function handler(self:nvim.type.vim.lsp.linked_editing_range.LinkedEditor, ?err:nvim.type.lsp.ResponseError, ?result:nvim.type.lsp.LinkedEditingRanges, ctx:nvim.type.lsp.HandlerContext):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.linked_editing_range.LinkedEditor> = self;
		final err:nvim.helper.Native.LuaObject<nvim.type.lsp.ResponseError> = err;
		final result:nvim.helper.Native.LuaObject<nvim.type.lsp.LinkedEditingRanges> = result;
		final ctx:nvim.helper.Native.LuaObject<nvim.type.lsp.HandlerContext> = ctx;
		return __handler(self, err, result, ctx);
	}

	/**
		Construct a new LinkedEditor for the buffer.
	**/
	@:luaDotMethod
	@:native("new")
	extern private function new_(buf:Int):nvim.type.vim.lsp.linked_editing_range.LinkedEditor;

	@:native("refresh")
	private extern function __refresh(self:nvim.type.vim.lsp.linked_editing_range.LinkedEditor):Dynamic;

	/**
		Refreshes the linked editing ranges by issuing a new request.
	**/
	inline private function refresh(self:nvim.type.vim.lsp.linked_editing_range.LinkedEditor):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.linked_editing_range.LinkedEditor> = self;
		return __refresh(self);
	}

}