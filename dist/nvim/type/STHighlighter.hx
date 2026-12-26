package nvim.type;

@:structInit class STHighlighter {
	extern public var active : lua.Table<Int, nvim.type.STHighlighter>;

	extern public var all : lua.Table<nvim.type.vim.lsp.capability.Name, nvim.type.vim.lsp.Capability>;

	/**
		augroup for buffer events
	**/
	extern public var augroup : Int;

	extern public var bufnr : Int;

	@:native("cancel_active_request")
	private extern function __cancel_active_request(self:nvim.type.STHighlighter, client_id:Any):Dynamic;

	inline private function cancel_active_request(self:nvim.type.STHighlighter, client_id:Any):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __cancel_active_request(self, client_id);
	}

	extern public var client_state : lua.Table<Int, nvim.type.STClientState>;

	/**
		milliseconds to debounce requests for new tokens
	**/
	extern public var debounce : Int;

	@:native("debounce_request")
	private extern function __debounce_request(self:nvim.type.STHighlighter):Dynamic;

	inline private function debounce_request(self:nvim.type.STHighlighter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __debounce_request(self);
	}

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

	@:native("get_overscan_range")
	private extern function __get_overscan_range(self:nvim.type.STHighlighter):nvim.type.lsp.Range;

	/**
		 Gets a range that encompasses all visible lines plus overscan across all windows
	**/
	inline private function get_overscan_range(self:nvim.type.STHighlighter):nvim.type.lsp.Range {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __get_overscan_range(self);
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

	@:native("mark_dirty")
	private extern function __mark_dirty(self:nvim.type.STHighlighter, client_id:Int):Dynamic;

	/**
		 Mark a client's results as dirty. This method will cancel any active
		 requests to the server and pause new highlights from being added
		 in the on_win callback. The rest of the current results are saved
		 in case the server supports delta requests.
	**/
	inline private function mark_dirty(self:nvim.type.STHighlighter, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __mark_dirty(self, client_id);
	}

	extern public var method : String;

	extern public var name : String;

	@:native("new")
	extern public function new_<T:(nvim.type.vim.lsp.Capability)>(self:T, bufnr:Int):T;

	@:native("on_attach")
	private extern function __on_attach(self:nvim.type.STHighlighter, client_id:Int):Dynamic;

	inline private function on_attach(self:nvim.type.STHighlighter, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __on_attach(self, client_id);
	}

	@:native("on_detach")
	private extern function __on_detach(self:nvim.type.STHighlighter, client_id:Int):Dynamic;

	inline private function on_detach(self:nvim.type.STHighlighter, client_id:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __on_detach(self, client_id);
	}

	@:native("on_win")
	private extern function __on_win(self:nvim.type.STHighlighter, topline:Int, botline:Int):Dynamic;

	/**
		 on_win handler for the decoration provider (see |nvim_set_decoration_provider|)
		
		 If there is a current result for the buffer and the version matches the
		 current document version, then the tokens are valid and can be applied. As
		 the buffer is drawn, this function will add extmark highlights for every
		 token in the range of visible lines. Once a highlight has been added, it
		 sticks around until the document changes and there's a new set of matching
		 highlight tokens available.
		
		 If this is the first time a buffer is being drawn with a new set of
		 highlights for the current document version, the namespace is cleared to
		 remove extmarks from the last version. It's done here instead of the response
		 handler to avoid the "blink" that occurs due to the timing between the
		 response handler and the actual redraw.
	**/
	inline private function on_win(self:nvim.type.STHighlighter, topline:Int, botline:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __on_win(self, topline, botline);
	}

	@:native("process_response")
	private extern function __process_response(self:nvim.type.STHighlighter, response:haxe.extern.EitherType<nvim.type.lsp.SemanticTokens, nvim.type.lsp.SemanticTokensDelta>, client:nvim.type.vim.lsp.Client, request_id:Int, version:Int, is_range_request:Bool):Dynamic;

	/**
		 This function will parse the semantic token responses and set up the cache
		 (current_result). It also performs document synchronization by checking the
		 version of the document associated with the resulting request_id and only
		 performing work if the response is not out-of-date.
		
		 Delta edits are applied if necessary, and new highlight ranges are calculated
		 and stored in the buffer state.
		
		 Finally, a redraw command is issued to force nvim to redraw the screen to
		 pick up changed highlight tokens.
	**/
	inline private function process_response(self:nvim.type.STHighlighter, response:haxe.extern.EitherType<nvim.type.lsp.SemanticTokens, nvim.type.lsp.SemanticTokensDelta>, client:nvim.type.vim.lsp.Client, request_id:Int, version:Int, is_range_request:Bool):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		return __process_response(self, response, client, request_id, version, is_range_request);
	}

	@:native("reset")
	private extern function __reset(self:nvim.type.STHighlighter):Dynamic;

	/**
		 Reset the buffer's highlighting state and clears the extmark highlights.
	**/
	inline private function reset(self:nvim.type.STHighlighter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __reset(self);
	}

	@:native("reset_timer")
	private extern function __reset_timer(self:nvim.type.STHighlighter):Dynamic;

	inline private function reset_timer(self:nvim.type.STHighlighter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __reset_timer(self);
	}

	@:native("send_full_delta_request")
	private extern function __send_full_delta_request(self:nvim.type.STHighlighter, client:nvim.type.vim.lsp.Client, state:nvim.type.STClientState, version:Int):Dynamic;

	/**
		 Send a full or delta request
	**/
	inline private function send_full_delta_request(self:nvim.type.STHighlighter, client:nvim.type.vim.lsp.Client, state:nvim.type.STClientState, version:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		final state:nvim.helper.Native.LuaObject<nvim.type.STClientState> = state;
		return __send_full_delta_request(self, client, state, version);
	}

	@:native("send_range_request")
	private extern function __send_range_request(self:nvim.type.STHighlighter, client:nvim.type.vim.lsp.Client, state:nvim.type.STClientState, version:Int):Dynamic;

	/**
		 Send a range request for the visible area
	**/
	inline private function send_range_request(self:nvim.type.STHighlighter, client:nvim.type.vim.lsp.Client, state:nvim.type.STClientState, version:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		final client:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = client;
		final state:nvim.helper.Native.LuaObject<nvim.type.STClientState> = state;
		return __send_range_request(self, client, state, version);
	}

	@:native("send_request")
	private extern function __send_request(self:nvim.type.STHighlighter):Dynamic;

	/**
		 This is the entry point for getting all the tokens in a buffer.
		
		 For the given clients (or all attached, if not provided), this sends semantic token requests to
		 ask for semantic tokens. If the server supports range requests and a full result has not been
		 processed yet, it will send a range request for the current visible range. Additionally, if a
		 result for the current document version hasn't been processed yet, it sends either a full or
		 delta request, depending on what the server supports and whether there's a current full result
		 for the previous document version.
		
		 This function will skip full/delta requests on servers where there is an already an active
		 full/delta request in flight for the same version. If there is a stale request in flight, that
		 is cancelled prior to sending a new one.
		
		 Finally, for successful requests, the requestId (full/delta) and document version are saved to
		 facilitate document synchronization in the response.
	**/
	inline private function send_request(self:nvim.type.STHighlighter):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.STHighlighter> = self;
		return __send_request(self);
	}

	/**
		uv_timer for debouncing requests for new tokens
	**/
	extern public var timer : lua.Table.AnyTable;

}