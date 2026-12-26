package nvim.type.vim.lsp;

@:structInit class Client {
	@:native("_add_workspace_folder")
	private extern function ___add_workspace_folder(self:nvim.type.vim.lsp.Client, ?dir:String):Dynamic;

	/**
		 Add a directory to the workspace folders.
	**/
	inline public function _add_workspace_folder(self:nvim.type.vim.lsp.Client, ?dir:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___add_workspace_folder(self, dir);
	}

	/**
		 Export for internal use only.
	**/
	extern public var _all : lua.Table<Int, nvim.type.vim.lsp.Client>;

	@:optional
	extern private var _before_init_cb : Null<nvim.type.vim.lsp.client.BeforeInitCb>;

	extern public var _enabled_capabilities : lua.Table<nvim.type.vim.lsp.capability.Name, Bool>;

	@:native("_get_language_id")
	private extern function ___get_language_id(self:nvim.type.vim.lsp.Client, bufnr:Any):String;

	inline private function _get_language_id(self:nvim.type.vim.lsp.Client, bufnr:Any):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___get_language_id(self, bufnr);
	}

	@:native("_get_registrations")
	private extern function ___get_registrations(self:nvim.type.vim.lsp.Client, provider:String, ?bufnr:Int):Null<lua.Table<Int, nvim.type.lsp.Registration>>;

	inline public function _get_registrations(self:nvim.type.vim.lsp.Client, provider:String, ?bufnr:Int):Null<lua.Table<Int, nvim.type.lsp.Registration>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___get_registrations(self, provider, bufnr);
	}

	/**
		
		 Track this so that we can escalate automatically if we've already tried a
		 graceful shutdown
	**/
	@:optional
	extern private var _graceful_shutdown_failed : Null<Bool>;

	extern private var _log_prefix : String;

	@:native("_notification")
	private extern function ___notification(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.servertoclient.Notification, params:lua.Table.AnyTable):Dynamic;

	/**
		 Handles a notification sent by an LSP server by invoking the
		 corresponding handler.
		
		@*param* `method` — LSP method name
		
		@*param* `params` — The parameters for that method.
		
		```lua
		--  LSP Notification (direction: serverToClient)
		method:
		    | '$/cancelRequest'
		    | '$/logTrace'
		    | '$/progress'
		    | 'telemetry/event'
		    | 'textDocument/publishDiagnostics'
		    | 'window/logMessage'
		    | 'window/showMessage'
		```
	**/
	inline private function _notification(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.servertoclient.Notification, params:lua.Table.AnyTable):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.servertoclient.Notification> = method;
		final params:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = params;
		return ___notification(self, method, params);
	}

	extern private var _on_attach_cbs : lua.Table<Int, nvim.type.vim.lsp.client.OnAttachCb>;

	@:native("_on_detach")
	private extern function ___on_detach(self:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic;

	/**
		@*param* `bufnr` — resolved buffer
	**/
	inline public function _on_detach(self:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___on_detach(self, bufnr);
	}

	@:native("_on_error")
	private extern function ___on_error(self:nvim.type.vim.lsp.Client, code:Int, err:Any):Dynamic;

	/**
		 Invoked when the client operation throws an error.
		
		@*param* `code` — Error code
		
		@*param* `err` — Other arguments may be passed depending on the error kind
		
		 `vim.lsp.rpc.client_errors[code]` to get a human-friendly name.
		See: ~vim.lsp.rpc.client_errors~ for possible errors. Use
	**/
	inline private function _on_error(self:nvim.type.vim.lsp.Client, code:Int, err:Any):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___on_error(self, code, err);
	}

	@:optional
	extern private var _on_error_cb : Null<(code:Int, err:String) -> Dynamic>;

	@:native("_on_exit")
	private extern function ___on_exit(self:nvim.type.vim.lsp.Client, code:Int, signal:Int):Dynamic;

	/**
		 Invoked on client exit.
		
		@*param* `code` — ) exit code of the process
		
		@*param* `signal` — the signal used to terminate (if any)
	**/
	inline private function _on_exit(self:nvim.type.vim.lsp.Client, code:Int, signal:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___on_exit(self, code, signal);
	}

	extern private var _on_exit_cbs : lua.Table<Int, nvim.type.vim.lsp.client.OnExitCb>;

	extern private var _on_init_cbs : lua.Table<Int, nvim.type.vim.lsp.client.OnInitCb>;

	/**
		
		 Whether on-type formatting is enabled for this client.
	**/
	@:optional
	extern public var _otf_enabled : Null<Bool>;

	@:native("_process_request")
	private extern function ___process_request(self:nvim.type.vim.lsp.Client, id:Int, req_type:String, ?bufnr:Int, ?method:nvim.type.vim.lsp.protocol.Method):Dynamic;

	/**
		@*param* `bufnr` — (only required for req_type='pending')
		
		@*param* `method` — (only required for req_type='pending')
		
		```lua
		req_type:
		    | 'pending'
		    | 'complete'
		    | 'cancel'
		
		--  LSP Message (direction: clientToServer).
		--  LSP Message (direction: clientToServer).
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP Request (direction: clientToServer)
		--  LSP Notification (direction: clientToServer)
		--  LSP Message (direction: serverToClient).
		--  LSP Request (direction: serverToClient)
		--  LSP Notification (direction: serverToClient)
		method:
		    | 'callHierarchy/incomingCalls'
		    | 'callHierarchy/outgoingCalls'
		    | 'codeAction/resolve'
		    | 'codeLens/resolve'
		    | 'completionItem/resolve'
		    | 'documentLink/resolve'
		    | 'initialize'
		    | 'inlayHint/resolve'
		    | 'shutdown'
		    | 'textDocument/codeAction'
		    | 'textDocument/codeLens'
		    | 'textDocument/colorPresentation'
		    | 'textDocument/completion'
		    | 'textDocument/declaration'
		    | 'textDocument/definition'
		    | 'textDocument/diagnostic'
		    | 'textDocument/documentColor'
		    | 'textDocument/documentHighlight'
		    | 'textDocument/documentLink'
		    | 'textDocument/documentSymbol'
		    | 'textDocument/foldingRange'
		    | 'textDocument/formatting'
		    | 'textDocument/hover'
		    | 'textDocument/implementation'
		    | 'textDocument/inlayHint'
		    | 'textDocument/inlineCompletion'
		    | 'textDocument/inlineValue'
		    | 'textDocument/linkedEditingRange'
		    | 'textDocument/moniker'
		    | 'textDocument/onTypeFormatting'
		    | 'textDocument/prepareCallHierarchy'
		    | 'textDocument/prepareRename'
		    | 'textDocument/prepareTypeHierarchy'
		    | 'textDocument/rangeFormatting'
		    | 'textDocument/rangesFormatting'
		    | 'textDocument/references'
		    | 'textDocument/rename'
		    | 'textDocument/selectionRange'
		    | 'textDocument/semanticTokens/full'
		    | 'textDocument/semanticTokens/full/delta'
		    | 'textDocument/semanticTokens/range'
		    | 'textDocument/signatureHelp'
		    | 'textDocument/typeDefinition'
		    | 'textDocument/willSaveWaitUntil'
		    | 'typeHierarchy/subtypes'
		    | 'typeHierarchy/supertypes'
		    | 'workspaceSymbol/resolve'
		    | 'workspace/diagnostic'
		    | 'workspace/executeCommand'
		    | 'workspace/symbol'
		    | 'workspace/textDocumentContent'
		    | 'workspace/willCreateFiles'
		    | 'workspace/willDeleteFiles'
		    | 'workspace/willRenameFiles'
		    | '$/cancelRequest'
		    | '$/progress'
		    | '$/setTrace'
		    | 'exit'
		    | 'initialized'
		    | 'notebookDocument/didChange'
		    | 'notebookDocument/didClose'
		    | 'notebookDocument/didOpen'
		    | 'notebookDocument/didSave'
		    | 'textDocument/didChange'
		    | 'textDocument/didClose'
		    | 'textDocument/didOpen'
		    | 'textDocument/didSave'
		    | 'textDocument/willSave'
		    | 'window/workDoneProgress/cancel'
		    | 'workspace/didChangeConfiguration'
		    | 'workspace/didChangeWatchedFiles'
		    | 'workspace/didChangeWorkspaceFolders'
		    | 'workspace/didCreateFiles'
		    | 'workspace/didDeleteFiles'
		    | 'workspace/didRenameFiles'
		    | 'client/registerCapability'
		    | 'client/unregisterCapability'
		    | 'window/showDocument'
		    | 'window/showMessageRequest'
		    | 'window/workDoneProgress/create'
		    | 'workspace/applyEdit'
		    | 'workspace/codeLens/refresh'
		    | 'workspace/configuration'
		    | 'workspace/diagnostic/refresh'
		    | 'workspace/foldingRange/refresh'
		    | 'workspace/inlayHint/refresh'
		    | 'workspace/inlineValue/refresh'
		    | 'workspace/semanticTokens/refresh'
		    | 'workspace/textDocumentContent/refresh'
		    | 'workspace/workspaceFolders'
		    | '$/cancelRequest'
		    | '$/logTrace'
		    | '$/progress'
		    | 'telemetry/event'
		    | 'textDocument/publishDiagnostics'
		    | 'window/logMessage'
		    | 'window/showMessage'
		```
	**/
	inline private function _process_request(self:nvim.type.vim.lsp.Client, id:Int, req_type:String, ?bufnr:Int, ?method:nvim.type.vim.lsp.protocol.Method):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.Method> = method;
		return ___process_request(self, id, req_type, bufnr, method);
	}

	@:native("_process_static_registrations")
	private extern function ___process_static_registrations(self:nvim.type.vim.lsp.Client):Dynamic;

	inline private function _process_static_registrations(self:nvim.type.vim.lsp.Client):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___process_static_registrations(self);
	}

	@:native("_provider_foreach")
	private extern function ___provider_foreach(self:nvim.type.vim.lsp.Client, method:haxe.extern.EitherType<nvim.type.vim.lsp.protocol.method.ClientToServer, nvim.type.vim.lsp.protocol.method.Registration>, fn:(capability_value:nvim.type.lsp.LSPAny) -> Dynamic):Dynamic;

	/**
		 Executes callback fn for all registrations for a given LSP method.
		
		 This handles both static capabilities (declared in server_capabilities during
		 initialization) and dynamic registrations (registered at runtime via
		 `client/registerCapability`).
		
		 Some methods may have multiple registrations (e.g., different documentSelectors
		 or configurations). The callback is invoked once for each registration.
		
		 Example: Getting diagnostic identifiers from all registrations
		     client:_provider_foreach('textDocument/diagnostic', function(cap)
		       print(cap.identifier)  -- "static-id", "dynamic-id-1", "dynamic-id-2"
		     end)
		
		 Note: Some capabilities alias to different providers. For example,
		 `workspace/diagnostic` uses the same `diagnosticProvider` as `textDocument/diagnostic`.
		
		@*param* `method` — LSP method name
		
		@*param* `fn` — Callback invoked for each matching capability
		
		```lua
		--  LSP Message (direction: clientToServer).
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP Request (direction: clientToServer)
		--  LSP Notification (direction: clientToServer)
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP registration methods
		method:
		    | 'callHierarchy/incomingCalls'
		    | 'callHierarchy/outgoingCalls'
		    | 'codeAction/resolve'
		    | 'codeLens/resolve'
		    | 'completionItem/resolve'
		    | 'documentLink/resolve'
		    | 'initialize'
		    | 'inlayHint/resolve'
		    | 'shutdown'
		    | 'textDocument/codeAction'
		    | 'textDocument/codeLens'
		    | 'textDocument/colorPresentation'
		    | 'textDocument/completion'
		    | 'textDocument/declaration'
		    | 'textDocument/definition'
		    | 'textDocument/diagnostic'
		    | 'textDocument/documentColor'
		    | 'textDocument/documentHighlight'
		    | 'textDocument/documentLink'
		    | 'textDocument/documentSymbol'
		    | 'textDocument/foldingRange'
		    | 'textDocument/formatting'
		    | 'textDocument/hover'
		    | 'textDocument/implementation'
		    | 'textDocument/inlayHint'
		    | 'textDocument/inlineCompletion'
		    | 'textDocument/inlineValue'
		    | 'textDocument/linkedEditingRange'
		    | 'textDocument/moniker'
		    | 'textDocument/onTypeFormatting'
		    | 'textDocument/prepareCallHierarchy'
		    | 'textDocument/prepareRename'
		    | 'textDocument/prepareTypeHierarchy'
		    | 'textDocument/rangeFormatting'
		    | 'textDocument/rangesFormatting'
		    | 'textDocument/references'
		    | 'textDocument/rename'
		    | 'textDocument/selectionRange'
		    | 'textDocument/semanticTokens/full'
		    | 'textDocument/semanticTokens/full/delta'
		    | 'textDocument/semanticTokens/range'
		    | 'textDocument/signatureHelp'
		    | 'textDocument/typeDefinition'
		    | 'textDocument/willSaveWaitUntil'
		    | 'typeHierarchy/subtypes'
		    | 'typeHierarchy/supertypes'
		    | 'workspaceSymbol/resolve'
		    | 'workspace/diagnostic'
		    | 'workspace/executeCommand'
		    | 'workspace/symbol'
		    | 'workspace/textDocumentContent'
		    | 'workspace/willCreateFiles'
		    | 'workspace/willDeleteFiles'
		    | 'workspace/willRenameFiles'
		    | '$/cancelRequest'
		    | '$/progress'
		    | '$/setTrace'
		    | 'exit'
		    | 'initialized'
		    | 'notebookDocument/didChange'
		    | 'notebookDocument/didClose'
		    | 'notebookDocument/didOpen'
		    | 'notebookDocument/didSave'
		    | 'textDocument/didChange'
		    | 'textDocument/didClose'
		    | 'textDocument/didOpen'
		    | 'textDocument/didSave'
		    | 'textDocument/willSave'
		    | 'window/workDoneProgress/cancel'
		    | 'workspace/didChangeConfiguration'
		    | 'workspace/didChangeWatchedFiles'
		    | 'workspace/didChangeWorkspaceFolders'
		    | 'workspace/didCreateFiles'
		    | 'workspace/didDeleteFiles'
		    | 'workspace/didRenameFiles'
		    | 'notebookDocument/sync'
		    | 'textDocument/semanticTokens'
		```
	**/
	inline public function _provider_foreach(self:nvim.type.vim.lsp.Client, method:haxe.extern.EitherType<nvim.type.vim.lsp.protocol.method.ClientToServer, nvim.type.vim.lsp.protocol.method.Registration>, fn:(capability_value:nvim.type.lsp.LSPAny) -> Dynamic):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___provider_foreach(self, method, fn);
	}

	@:native("_register")
	private extern function ___register(self:nvim.type.vim.lsp.Client, registrations:lua.Table<Int, nvim.type.lsp.Registration>):Dynamic;

	inline public function _register(self:nvim.type.vim.lsp.Client, registrations:Array<nvim.type.lsp.Registration>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final registrations:nvim.helper.Native.LuaArray<nvim.type.lsp.Registration> = registrations;
		return ___register(self, registrations);
	}

	@:native("_register_dynamic")
	private extern function ___register_dynamic(self:nvim.type.vim.lsp.Client, registrations:lua.Table<Int, nvim.type.lsp.Registration>):Dynamic;

	inline private function _register_dynamic(self:nvim.type.vim.lsp.Client, registrations:Array<nvim.type.lsp.Registration>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final registrations:nvim.helper.Native.LuaArray<nvim.type.lsp.Registration> = registrations;
		return ___register_dynamic(self, registrations);
	}

	@:native("_registration_provider")
	private extern function ___registration_provider(self:nvim.type.vim.lsp.Client, method:haxe.extern.EitherType<nvim.type.vim.lsp.protocol.Method, nvim.type.vim.lsp.protocol.method.Registration>):String;

	/**
		 Get provider for a method to be registered dynamically.
		
		```lua
		--  LSP Message (direction: clientToServer).
		--  LSP Message (direction: clientToServer).
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP Request (direction: clientToServer)
		--  LSP Notification (direction: clientToServer)
		--  LSP Message (direction: serverToClient).
		--  LSP Request (direction: serverToClient)
		--  LSP Notification (direction: serverToClient)
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP registration methods
		method:
		    | 'callHierarchy/incomingCalls'
		    | 'callHierarchy/outgoingCalls'
		    | 'codeAction/resolve'
		    | 'codeLens/resolve'
		    | 'completionItem/resolve'
		    | 'documentLink/resolve'
		    | 'initialize'
		    | 'inlayHint/resolve'
		    | 'shutdown'
		    | 'textDocument/codeAction'
		    | 'textDocument/codeLens'
		    | 'textDocument/colorPresentation'
		    | 'textDocument/completion'
		    | 'textDocument/declaration'
		    | 'textDocument/definition'
		    | 'textDocument/diagnostic'
		    | 'textDocument/documentColor'
		    | 'textDocument/documentHighlight'
		    | 'textDocument/documentLink'
		    | 'textDocument/documentSymbol'
		    | 'textDocument/foldingRange'
		    | 'textDocument/formatting'
		    | 'textDocument/hover'
		    | 'textDocument/implementation'
		    | 'textDocument/inlayHint'
		    | 'textDocument/inlineCompletion'
		    | 'textDocument/inlineValue'
		    | 'textDocument/linkedEditingRange'
		    | 'textDocument/moniker'
		    | 'textDocument/onTypeFormatting'
		    | 'textDocument/prepareCallHierarchy'
		    | 'textDocument/prepareRename'
		    | 'textDocument/prepareTypeHierarchy'
		    | 'textDocument/rangeFormatting'
		    | 'textDocument/rangesFormatting'
		    | 'textDocument/references'
		    | 'textDocument/rename'
		    | 'textDocument/selectionRange'
		    | 'textDocument/semanticTokens/full'
		    | 'textDocument/semanticTokens/full/delta'
		    | 'textDocument/semanticTokens/range'
		    | 'textDocument/signatureHelp'
		    | 'textDocument/typeDefinition'
		    | 'textDocument/willSaveWaitUntil'
		    | 'typeHierarchy/subtypes'
		    | 'typeHierarchy/supertypes'
		    | 'workspaceSymbol/resolve'
		    | 'workspace/diagnostic'
		    | 'workspace/executeCommand'
		    | 'workspace/symbol'
		    | 'workspace/textDocumentContent'
		    | 'workspace/willCreateFiles'
		    | 'workspace/willDeleteFiles'
		    | 'workspace/willRenameFiles'
		    | '$/cancelRequest'
		    | '$/progress'
		    | '$/setTrace'
		    | 'exit'
		    | 'initialized'
		    | 'notebookDocument/didChange'
		    | 'notebookDocument/didClose'
		    | 'notebookDocument/didOpen'
		    | 'notebookDocument/didSave'
		    | 'textDocument/didChange'
		    | 'textDocument/didClose'
		    | 'textDocument/didOpen'
		    | 'textDocument/didSave'
		    | 'textDocument/willSave'
		    | 'window/workDoneProgress/cancel'
		    | 'workspace/didChangeConfiguration'
		    | 'workspace/didChangeWatchedFiles'
		    | 'workspace/didChangeWorkspaceFolders'
		    | 'workspace/didCreateFiles'
		    | 'workspace/didDeleteFiles'
		    | 'workspace/didRenameFiles'
		    | 'client/registerCapability'
		    | 'client/unregisterCapability'
		    | 'window/showDocument'
		    | 'window/showMessageRequest'
		    | 'window/workDoneProgress/create'
		    | 'workspace/applyEdit'
		    | 'workspace/codeLens/refresh'
		    | 'workspace/configuration'
		    | 'workspace/diagnostic/refresh'
		    | 'workspace/foldingRange/refresh'
		    | 'workspace/inlayHint/refresh'
		    | 'workspace/inlineValue/refresh'
		    | 'workspace/semanticTokens/refresh'
		    | 'workspace/textDocumentContent/refresh'
		    | 'workspace/workspaceFolders'
		    | '$/cancelRequest'
		    | '$/logTrace'
		    | '$/progress'
		    | 'telemetry/event'
		    | 'textDocument/publishDiagnostics'
		    | 'window/logMessage'
		    | 'window/showMessage'
		    | 'notebookDocument/sync'
		    | 'textDocument/semanticTokens'
		```
	**/
	inline public function _registration_provider(self:nvim.type.vim.lsp.Client, method:haxe.extern.EitherType<nvim.type.vim.lsp.protocol.Method, nvim.type.vim.lsp.protocol.method.Registration>):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___registration_provider(self, method);
	}

	@:native("_remove_workspace_folder")
	private extern function ___remove_workspace_folder(self:nvim.type.vim.lsp.Client, ?dir:String):Dynamic;

	/**
		 Remove a directory to the workspace folders.
	**/
	inline public function _remove_workspace_folder(self:nvim.type.vim.lsp.Client, ?dir:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___remove_workspace_folder(self, dir);
	}

	@:native("_resolve_handler")
	private extern function ___resolve_handler(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.Method):Null<nvim.type.lsp.Handler>;

	/**
		 Returns the handler associated with an LSP method.
		 Returns the default handler if the user hasn't set a custom one.
		
		@*param* `method` — LSP method name
		
		@*return* `handler` — for the given method, if defined, or the default from |vim.lsp.handlers|
		
		```lua
		--  LSP Message (direction: clientToServer).
		--  LSP Message (direction: clientToServer).
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP Request (direction: clientToServer)
		--  LSP Notification (direction: clientToServer)
		--  LSP Message (direction: serverToClient).
		--  LSP Request (direction: serverToClient)
		--  LSP Notification (direction: serverToClient)
		method:
		    | 'callHierarchy/incomingCalls'
		    | 'callHierarchy/outgoingCalls'
		    | 'codeAction/resolve'
		    | 'codeLens/resolve'
		    | 'completionItem/resolve'
		    | 'documentLink/resolve'
		    | 'initialize'
		    | 'inlayHint/resolve'
		    | 'shutdown'
		    | 'textDocument/codeAction'
		    | 'textDocument/codeLens'
		    | 'textDocument/colorPresentation'
		    | 'textDocument/completion'
		    | 'textDocument/declaration'
		    | 'textDocument/definition'
		    | 'textDocument/diagnostic'
		    | 'textDocument/documentColor'
		    | 'textDocument/documentHighlight'
		    | 'textDocument/documentLink'
		    | 'textDocument/documentSymbol'
		    | 'textDocument/foldingRange'
		    | 'textDocument/formatting'
		    | 'textDocument/hover'
		    | 'textDocument/implementation'
		    | 'textDocument/inlayHint'
		    | 'textDocument/inlineCompletion'
		    | 'textDocument/inlineValue'
		    | 'textDocument/linkedEditingRange'
		    | 'textDocument/moniker'
		    | 'textDocument/onTypeFormatting'
		    | 'textDocument/prepareCallHierarchy'
		    | 'textDocument/prepareRename'
		    | 'textDocument/prepareTypeHierarchy'
		    | 'textDocument/rangeFormatting'
		    | 'textDocument/rangesFormatting'
		    | 'textDocument/references'
		    | 'textDocument/rename'
		    | 'textDocument/selectionRange'
		    | 'textDocument/semanticTokens/full'
		    | 'textDocument/semanticTokens/full/delta'
		    | 'textDocument/semanticTokens/range'
		    | 'textDocument/signatureHelp'
		    | 'textDocument/typeDefinition'
		    | 'textDocument/willSaveWaitUntil'
		    | 'typeHierarchy/subtypes'
		    | 'typeHierarchy/supertypes'
		    | 'workspaceSymbol/resolve'
		    | 'workspace/diagnostic'
		    | 'workspace/executeCommand'
		    | 'workspace/symbol'
		    | 'workspace/textDocumentContent'
		    | 'workspace/willCreateFiles'
		    | 'workspace/willDeleteFiles'
		    | 'workspace/willRenameFiles'
		    | '$/cancelRequest'
		    | '$/progress'
		    | '$/setTrace'
		    | 'exit'
		    | 'initialized'
		    | 'notebookDocument/didChange'
		    | 'notebookDocument/didClose'
		    | 'notebookDocument/didOpen'
		    | 'notebookDocument/didSave'
		    | 'textDocument/didChange'
		    | 'textDocument/didClose'
		    | 'textDocument/didOpen'
		    | 'textDocument/didSave'
		    | 'textDocument/willSave'
		    | 'window/workDoneProgress/cancel'
		    | 'workspace/didChangeConfiguration'
		    | 'workspace/didChangeWatchedFiles'
		    | 'workspace/didChangeWorkspaceFolders'
		    | 'workspace/didCreateFiles'
		    | 'workspace/didDeleteFiles'
		    | 'workspace/didRenameFiles'
		    | 'client/registerCapability'
		    | 'client/unregisterCapability'
		    | 'window/showDocument'
		    | 'window/showMessageRequest'
		    | 'window/workDoneProgress/create'
		    | 'workspace/applyEdit'
		    | 'workspace/codeLens/refresh'
		    | 'workspace/configuration'
		    | 'workspace/diagnostic/refresh'
		    | 'workspace/foldingRange/refresh'
		    | 'workspace/inlayHint/refresh'
		    | 'workspace/inlineValue/refresh'
		    | 'workspace/semanticTokens/refresh'
		    | 'workspace/textDocumentContent/refresh'
		    | 'workspace/workspaceFolders'
		    | '$/cancelRequest'
		    | '$/logTrace'
		    | '$/progress'
		    | 'telemetry/event'
		    | 'textDocument/publishDiagnostics'
		    | 'window/logMessage'
		    | 'window/showMessage'
		```
	**/
	inline private function _resolve_handler(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.Method):Null<nvim.type.lsp.Handler> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.Method> = method;
		return ___resolve_handler(self, method);
	}

	@:native("_restart")
	private extern function ___restart(self:nvim.type.vim.lsp.Client, ?force:haxe.extern.EitherType<Bool, Int>):Dynamic;

	/**
		 Stops a client, then starts a new client with the same config and attached
		 buffers.
		
		@*param* `force` — See [Client:stop()] for details.
		
		                               (default: `self.exit_timeout`)
	**/
	inline public function _restart(self:nvim.type.vim.lsp.Client, ?force:haxe.extern.EitherType<Bool, Int>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___restart(self, force);
	}

	@:native("_run_callbacks")
	private extern function ___run_callbacks(self:nvim.type.vim.lsp.Client, cbs:lua.Table<Int, haxe.Constraints.Function>, error_id:Int, ___:haxe.Rest<Any>):Dynamic;

	inline private function _run_callbacks(self:nvim.type.vim.lsp.Client, cbs:Array<haxe.Constraints.Function>, error_id:Int, ___:haxe.Rest<Any>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final cbs:nvim.helper.Native.LuaArray<haxe.Constraints.Function> = cbs;
		return ___run_callbacks(self, cbs, error_id, ...___);
	}

	@:native("_server_request")
	private extern function ___server_request(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.ServerToClient, params:lua.Table.AnyTable):nvim.helper.Multireturn<Any, Null<nvim.type.lsp.ResponseError>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Handles a request from an LSP server by invoking the corresponding handler.
		
		@*param* `method` — LSP method name
		
		@*param* `params` — The parameters for that method
		
		@*return* `result`
		
		@*return* `error` — code and message set in case an exception happens during the request.
		
		```lua
		--  LSP Message (direction: serverToClient).
		--  LSP Request (direction: serverToClient)
		--  LSP Notification (direction: serverToClient)
		method:
		    | 'client/registerCapability'
		    | 'client/unregisterCapability'
		    | 'window/showDocument'
		    | 'window/showMessageRequest'
		    | 'window/workDoneProgress/create'
		    | 'workspace/applyEdit'
		    | 'workspace/codeLens/refresh'
		    | 'workspace/configuration'
		    | 'workspace/diagnostic/refresh'
		    | 'workspace/foldingRange/refresh'
		    | 'workspace/inlayHint/refresh'
		    | 'workspace/inlineValue/refresh'
		    | 'workspace/semanticTokens/refresh'
		    | 'workspace/textDocumentContent/refresh'
		    | 'workspace/workspaceFolders'
		    | '$/cancelRequest'
		    | '$/logTrace'
		    | '$/progress'
		    | 'telemetry/event'
		    | 'textDocument/publishDiagnostics'
		    | 'window/logMessage'
		    | 'window/showMessage'
		```
	**/
	inline private function _server_request(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.ServerToClient, params:lua.Table.AnyTable):nvim.helper.Multireturn.Return2<Any, Null<nvim.type.lsp.ResponseError>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.ServerToClient> = method;
		final params:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = params;
		return ___server_request(self, method, params);
	}

	/**
		
		 Timer for stop() with timeout.
	**/
	@:optional
	extern private var _shutdown_timer : Null<nvim.type.uv.UvTimerT>;

	@:native("_supports_registration")
	private extern function ___supports_registration(self:nvim.type.vim.lsp.Client, method:haxe.extern.EitherType<nvim.type.vim.lsp.protocol.Method, nvim.type.vim.lsp.protocol.method.Registration>):Bool;

	/**
		 Get options for a method that is registered dynamically.
		
		```lua
		--  LSP Message (direction: clientToServer).
		--  LSP Message (direction: clientToServer).
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP Request (direction: clientToServer)
		--  LSP Notification (direction: clientToServer)
		--  LSP Message (direction: serverToClient).
		--  LSP Request (direction: serverToClient)
		--  LSP Notification (direction: serverToClient)
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP registration methods
		method:
		    | 'callHierarchy/incomingCalls'
		    | 'callHierarchy/outgoingCalls'
		    | 'codeAction/resolve'
		    | 'codeLens/resolve'
		    | 'completionItem/resolve'
		    | 'documentLink/resolve'
		    | 'initialize'
		    | 'inlayHint/resolve'
		    | 'shutdown'
		    | 'textDocument/codeAction'
		    | 'textDocument/codeLens'
		    | 'textDocument/colorPresentation'
		    | 'textDocument/completion'
		    | 'textDocument/declaration'
		    | 'textDocument/definition'
		    | 'textDocument/diagnostic'
		    | 'textDocument/documentColor'
		    | 'textDocument/documentHighlight'
		    | 'textDocument/documentLink'
		    | 'textDocument/documentSymbol'
		    | 'textDocument/foldingRange'
		    | 'textDocument/formatting'
		    | 'textDocument/hover'
		    | 'textDocument/implementation'
		    | 'textDocument/inlayHint'
		    | 'textDocument/inlineCompletion'
		    | 'textDocument/inlineValue'
		    | 'textDocument/linkedEditingRange'
		    | 'textDocument/moniker'
		    | 'textDocument/onTypeFormatting'
		    | 'textDocument/prepareCallHierarchy'
		    | 'textDocument/prepareRename'
		    | 'textDocument/prepareTypeHierarchy'
		    | 'textDocument/rangeFormatting'
		    | 'textDocument/rangesFormatting'
		    | 'textDocument/references'
		    | 'textDocument/rename'
		    | 'textDocument/selectionRange'
		    | 'textDocument/semanticTokens/full'
		    | 'textDocument/semanticTokens/full/delta'
		    | 'textDocument/semanticTokens/range'
		    | 'textDocument/signatureHelp'
		    | 'textDocument/typeDefinition'
		    | 'textDocument/willSaveWaitUntil'
		    | 'typeHierarchy/subtypes'
		    | 'typeHierarchy/supertypes'
		    | 'workspaceSymbol/resolve'
		    | 'workspace/diagnostic'
		    | 'workspace/executeCommand'
		    | 'workspace/symbol'
		    | 'workspace/textDocumentContent'
		    | 'workspace/willCreateFiles'
		    | 'workspace/willDeleteFiles'
		    | 'workspace/willRenameFiles'
		    | '$/cancelRequest'
		    | '$/progress'
		    | '$/setTrace'
		    | 'exit'
		    | 'initialized'
		    | 'notebookDocument/didChange'
		    | 'notebookDocument/didClose'
		    | 'notebookDocument/didOpen'
		    | 'notebookDocument/didSave'
		    | 'textDocument/didChange'
		    | 'textDocument/didClose'
		    | 'textDocument/didOpen'
		    | 'textDocument/didSave'
		    | 'textDocument/willSave'
		    | 'window/workDoneProgress/cancel'
		    | 'workspace/didChangeConfiguration'
		    | 'workspace/didChangeWatchedFiles'
		    | 'workspace/didChangeWorkspaceFolders'
		    | 'workspace/didCreateFiles'
		    | 'workspace/didDeleteFiles'
		    | 'workspace/didRenameFiles'
		    | 'client/registerCapability'
		    | 'client/unregisterCapability'
		    | 'window/showDocument'
		    | 'window/showMessageRequest'
		    | 'window/workDoneProgress/create'
		    | 'workspace/applyEdit'
		    | 'workspace/codeLens/refresh'
		    | 'workspace/configuration'
		    | 'workspace/diagnostic/refresh'
		    | 'workspace/foldingRange/refresh'
		    | 'workspace/inlayHint/refresh'
		    | 'workspace/inlineValue/refresh'
		    | 'workspace/semanticTokens/refresh'
		    | 'workspace/textDocumentContent/refresh'
		    | 'workspace/workspaceFolders'
		    | '$/cancelRequest'
		    | '$/logTrace'
		    | '$/progress'
		    | 'telemetry/event'
		    | 'textDocument/publishDiagnostics'
		    | 'window/logMessage'
		    | 'window/showMessage'
		    | 'notebookDocument/sync'
		    | 'textDocument/semanticTokens'
		```
	**/
	inline public function _supports_registration(self:nvim.type.vim.lsp.Client, method:haxe.extern.EitherType<nvim.type.vim.lsp.protocol.Method, nvim.type.vim.lsp.protocol.method.Registration>):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___supports_registration(self, method);
	}

	@:native("_text_document_did_close_handler")
	private extern function ___text_document_did_close_handler(self:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic;

	/**
		 Default handler for the 'textDocument/didClose' LSP notification.
		
		@*param* `bufnr` — Number of the buffer, or 0 for current
	**/
	inline public function _text_document_did_close_handler(self:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___text_document_did_close_handler(self, bufnr);
	}

	@:native("_text_document_did_open_handler")
	private extern function ___text_document_did_open_handler(self:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic;

	/**
		 Default handler for the 'textDocument/didOpen' LSP notification.
		
		@*param* `bufnr` — Number of the buffer, or 0 for current
	**/
	inline public function _text_document_did_open_handler(self:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return ___text_document_did_open_handler(self, bufnr);
	}

	/**
		
		 The initial trace setting. If omitted trace is disabled ("off").
		 trace = "off" | "messages" | "verbose";
	**/
	extern private var _trace : String;

	@:native("_unregister")
	private extern function ___unregister(self:nvim.type.vim.lsp.Client, unregistrations:lua.Table<Int, nvim.type.lsp.Unregistration>):Dynamic;

	inline public function _unregister(self:nvim.type.vim.lsp.Client, unregistrations:Array<nvim.type.lsp.Unregistration>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final unregistrations:nvim.helper.Native.LuaArray<nvim.type.lsp.Unregistration> = unregistrations;
		return ___unregister(self, unregistrations);
	}

	@:native("_unregister_dynamic")
	private extern function ___unregister_dynamic(self:nvim.type.vim.lsp.Client, unregistrations:lua.Table<Int, nvim.type.lsp.Unregistration>):Dynamic;

	inline private function _unregister_dynamic(self:nvim.type.vim.lsp.Client, unregistrations:Array<nvim.type.lsp.Unregistration>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final unregistrations:nvim.helper.Native.LuaArray<nvim.type.lsp.Unregistration> = unregistrations;
		return ___unregister_dynamic(self, unregistrations);
	}

	/**
		
		 Each buffer's last used `languageId`.
	**/
	extern public var attached_buffers : lua.Table<Int, String>;

	@:native("cancel_request")
	private extern function __cancel_request(self:nvim.type.vim.lsp.Client, id:Int):Bool;

	/**
		 Cancels a request with a given request id.
		
		@*param* `id` — id of request to cancel
		
		@*return* `status` — indicating if the notification was successful.
		
		 @see |Client:notify()|
	**/
	inline public function cancel_request(self:nvim.type.vim.lsp.Client, id:Int):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return __cancel_request(self, id);
	}

	/**
		
		 Capabilities provided by the client (editor or tool), at startup.
	**/
	extern public var capabilities : nvim.type.lsp.ClientCapabilities;

	/**
		
		 Client commands. See [vim.lsp.ClientConfig].
	**/
	extern public var commands : lua.Table<String, (command:nvim.type.lsp.Command, ctx:lua.Table.AnyTable) -> Dynamic>;

	/**
		
		 Copy of the config passed to |vim.lsp.start()|.
	**/
	extern public var config : nvim.type.vim.lsp.ClientConfig;

	@:native("create")
	@:luaDotMethod
	private extern function __create(config:nvim.type.vim.lsp.ClientConfig):Null<nvim.type.vim.lsp.Client>;

	/**
		 @nodoc
	**/
	inline public function create(config:nvim.type.vim.lsp.ClientConfig):Null<nvim.type.vim.lsp.Client> {
		final config:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.ClientConfig> = config;
		return __create(config);
	}

	/**
		
		 Capabilities provided at runtime (after startup).
	**/
	extern public var dynamic_capabilities : nvim.type.lsp.DynamicCapabilities;

	@:native("exec_cmd")
	private extern function __exec_cmd(self:nvim.type.vim.lsp.Client, cmd:nvim.type.lsp.Command, ?context:{ @:optional
	var bufnr : Null<Int>; }, ?handler:nvim.type.lsp.Handler):Dynamic;

	/**
		 Execute a lsp command, either via client command function (if available)
		 or via workspace/executeCommand (if supported by the server)
		
		@*param* `handler` — only called if a server command
	**/
	inline public function exec_cmd(self:nvim.type.vim.lsp.Client, cmd:nvim.type.lsp.Command, ?context:{ @:optional
	var bufnr : Null<Int>; }, ?handler:nvim.type.lsp.Handler):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final cmd:nvim.helper.Native.LuaObject<nvim.type.lsp.Command> = cmd;
		final context:nvim.helper.Native.LuaObject<{ @:optional
var bufnr : Null<Int>; }> = context;
		final handler:nvim.helper.Native.LuaObject<nvim.type.lsp.Handler> = handler;
		return __exec_cmd(self, cmd, context, handler);
	}

	/**
		
		 See [vim.lsp.ClientConfig].
		 (default: `false`)
	**/
	extern public var exit_timeout : haxe.extern.EitherType<Bool, Int>;

	/**
		
		 Experimental client flags:
	**/
	extern public var flags : nvim.type.vim.lsp.client.Flags;

	/**
		
		 See [vim.lsp.ClientConfig].
	**/
	@:luaDotMethod
	extern public function get_language_id(bufnr:Int, filetype:String):String;

	/**
		
		 See [vim.lsp.ClientConfig].
	**/
	extern public var handlers : lua.Table<String, nvim.type.lsp.Handler>;

	/**
		
		 The id allocated to the client.
	**/
	extern public var id : Int;

	@:native("initialize")
	private extern function __initialize(self:nvim.type.vim.lsp.Client):Dynamic;

	/**
		 @nodoc
	**/
	inline public function initialize(self:nvim.type.vim.lsp.Client):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return __initialize(self);
	}

	@:optional
	extern public var initialized : Null<Bool>;

	@:native("is_stopped")
	private extern function __is_stopped(self:nvim.type.vim.lsp.Client):Bool;

	/**
		 Checks whether a client is stopped.
		
		@*return* — true if client is stopped or in the process of being
		
		 stopped; false otherwise
	**/
	inline public function is_stopped(self:nvim.type.vim.lsp.Client):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return __is_stopped(self);
	}

	/**
		
		 See [vim.lsp.ClientConfig].
	**/
	extern public var name : String;

	@:native("notify")
	private extern function __notify(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.clienttoserver.Notification, ?params:lua.Table.AnyTable, ?bufnr:Int):Bool;

	/**
		 Sends a notification to an LSP server.
		
		@*param* `method` — LSP method name.
		
		@*param* `params` — LSP request params.
		
		@*param* `bufnr` — Buffer associated with notification.
		
		@*return* `status` — indicating if the notification was successful.
		
		                        If it is false, then the client has shutdown.
		
		```lua
		--  LSP Notification (direction: clientToServer)
		method:
		    | '$/cancelRequest'
		    | '$/progress'
		    | '$/setTrace'
		    | 'exit'
		    | 'initialized'
		    | 'notebookDocument/didChange'
		    | 'notebookDocument/didClose'
		    | 'notebookDocument/didOpen'
		    | 'notebookDocument/didSave'
		    | 'textDocument/didChange'
		    | 'textDocument/didClose'
		    | 'textDocument/didOpen'
		    | 'textDocument/didSave'
		    | 'textDocument/willSave'
		    | 'window/workDoneProgress/cancel'
		    | 'workspace/didChangeConfiguration'
		    | 'workspace/didChangeWatchedFiles'
		    | 'workspace/didChangeWorkspaceFolders'
		    | 'workspace/didCreateFiles'
		    | 'workspace/didDeleteFiles'
		    | 'workspace/didRenameFiles'
		```
	**/
	inline public function notify(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.clienttoserver.Notification, ?params:lua.Table.AnyTable, ?bufnr:Int):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.clienttoserver.Notification> = method;
		final params:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = params;
		return __notify(self, method, params, bufnr);
	}

	/**
		
		 See [vim.lsp.ClientConfig].
	**/
	extern public var offset_encoding : String;

	@:native("on_attach")
	private extern function __on_attach(self:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic;

	/**
		 Runs the on_attach function from the client's config if it was defined.
		 Useful for buffer-local setup.
		
		@*param* `bufnr` — Buffer number
	**/
	inline public function on_attach(self:nvim.type.vim.lsp.Client, bufnr:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return __on_attach(self, bufnr);
	}

	/**
		
		 A ring buffer (|vim.ringbuf()|) containing progress messages
		 sent by the server.
	**/
	extern public var progress : nvim.type.vim.lsp.client.Progress;

	extern private var registrations : lua.Table<String, lua.Table<Int, nvim.type.lsp.Registration>>;

	@:native("request")
	private extern function __request(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.clienttoserver.Request, ?params:lua.Table.AnyTable, ?handler:nvim.type.lsp.Handler, ?bufnr:Int):nvim.helper.Multireturn<Bool, Null<Int>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sends a request to the server.
		
		 This is a thin wrapper around {client.rpc.request} with some additional
		 checks for capabilities and handler availability.
		
		@*param* `method` — LSP method name.
		
		@*param* `params` — LSP request params.
		
		@*param* `handler` — Response |lsp-handler| for this method.
		
		@*param* `bufnr` — (default: 0) Buffer handle, or 0 for current.
		
		@*return* `status` — indicates whether the request was successful.
		
		     If it is `false`, then it will always be `false` (the client has shutdown).
		
		@*return* `request_id` — Can be used with |Client:cancel_request()|.
		
		                             `nil` is request failed.
		 to cancel the-request.
		 @see |vim.lsp.buf_request_all()|
		
		```lua
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP Request (direction: clientToServer)
		method:
		    | 'callHierarchy/incomingCalls'
		    | 'callHierarchy/outgoingCalls'
		    | 'codeAction/resolve'
		    | 'codeLens/resolve'
		    | 'completionItem/resolve'
		    | 'documentLink/resolve'
		    | 'initialize'
		    | 'inlayHint/resolve'
		    | 'shutdown'
		    | 'textDocument/codeAction'
		    | 'textDocument/codeLens'
		    | 'textDocument/colorPresentation'
		    | 'textDocument/completion'
		    | 'textDocument/declaration'
		    | 'textDocument/definition'
		    | 'textDocument/diagnostic'
		    | 'textDocument/documentColor'
		    | 'textDocument/documentHighlight'
		    | 'textDocument/documentLink'
		    | 'textDocument/documentSymbol'
		    | 'textDocument/foldingRange'
		    | 'textDocument/formatting'
		    | 'textDocument/hover'
		    | 'textDocument/implementation'
		    | 'textDocument/inlayHint'
		    | 'textDocument/inlineCompletion'
		    | 'textDocument/inlineValue'
		    | 'textDocument/linkedEditingRange'
		    | 'textDocument/moniker'
		    | 'textDocument/onTypeFormatting'
		    | 'textDocument/prepareCallHierarchy'
		    | 'textDocument/prepareRename'
		    | 'textDocument/prepareTypeHierarchy'
		    | 'textDocument/rangeFormatting'
		    | 'textDocument/rangesFormatting'
		    | 'textDocument/references'
		    | 'textDocument/rename'
		    | 'textDocument/selectionRange'
		    | 'textDocument/semanticTokens/full'
		    | 'textDocument/semanticTokens/full/delta'
		    | 'textDocument/semanticTokens/range'
		    | 'textDocument/signatureHelp'
		    | 'textDocument/typeDefinition'
		    | 'textDocument/willSaveWaitUntil'
		    | 'typeHierarchy/subtypes'
		    | 'typeHierarchy/supertypes'
		    | 'workspaceSymbol/resolve'
		    | 'workspace/diagnostic'
		    | 'workspace/executeCommand'
		    | 'workspace/symbol'
		    | 'workspace/textDocumentContent'
		    | 'workspace/willCreateFiles'
		    | 'workspace/willDeleteFiles'
		    | 'workspace/willRenameFiles'
		```
	**/
	inline public function request(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.clienttoserver.Request, ?params:lua.Table.AnyTable, ?handler:nvim.type.lsp.Handler, ?bufnr:Int):nvim.helper.Multireturn.Return2<Bool, Null<Int>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.clienttoserver.Request> = method;
		final params:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = params;
		final handler:nvim.helper.Native.LuaObject<nvim.type.lsp.Handler> = handler;
		return __request(self, method, params, handler, bufnr);
	}

	@:native("request_sync")
	private extern function __request_sync(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.clienttoserver.Request, params:lua.Table.AnyTable, ?timeout_ms:Int, ?bufnr:Int):nvim.helper.Multireturn<Null<{ @:optional
	var err : Null<nvim.type.lsp.ResponseError>; var result : Any; }>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sends a request to the server and synchronously waits for the response.
		
		 This is a wrapper around |Client:request()|
		
		@*param* `method` — LSP method name.
		
		@*param* `params` — LSP request params.
		
		@*param* `timeout_ms` — Maximum time in milliseconds to wait for
		
		                                a result. Defaults to 1000
		
		@*param* `bufnr` — (default: 0) Buffer handle, or 0 for current.
		
		@*return* — `result` and `err` from the |lsp-handler|.
		
		                 `nil` is the request was unsuccessful
		
		@*return* `err` — On timeout, cancel or error, where `err` is a
		
		                 string describing the failure reason.
		 @see |vim.lsp.buf_request_sync()|
		
		```lua
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP Request (direction: clientToServer)
		method:
		    | 'callHierarchy/incomingCalls'
		    | 'callHierarchy/outgoingCalls'
		    | 'codeAction/resolve'
		    | 'codeLens/resolve'
		    | 'completionItem/resolve'
		    | 'documentLink/resolve'
		    | 'initialize'
		    | 'inlayHint/resolve'
		    | 'shutdown'
		    | 'textDocument/codeAction'
		    | 'textDocument/codeLens'
		    | 'textDocument/colorPresentation'
		    | 'textDocument/completion'
		    | 'textDocument/declaration'
		    | 'textDocument/definition'
		    | 'textDocument/diagnostic'
		    | 'textDocument/documentColor'
		    | 'textDocument/documentHighlight'
		    | 'textDocument/documentLink'
		    | 'textDocument/documentSymbol'
		    | 'textDocument/foldingRange'
		    | 'textDocument/formatting'
		    | 'textDocument/hover'
		    | 'textDocument/implementation'
		    | 'textDocument/inlayHint'
		    | 'textDocument/inlineCompletion'
		    | 'textDocument/inlineValue'
		    | 'textDocument/linkedEditingRange'
		    | 'textDocument/moniker'
		    | 'textDocument/onTypeFormatting'
		    | 'textDocument/prepareCallHierarchy'
		    | 'textDocument/prepareRename'
		    | 'textDocument/prepareTypeHierarchy'
		    | 'textDocument/rangeFormatting'
		    | 'textDocument/rangesFormatting'
		    | 'textDocument/references'
		    | 'textDocument/rename'
		    | 'textDocument/selectionRange'
		    | 'textDocument/semanticTokens/full'
		    | 'textDocument/semanticTokens/full/delta'
		    | 'textDocument/semanticTokens/range'
		    | 'textDocument/signatureHelp'
		    | 'textDocument/typeDefinition'
		    | 'textDocument/willSaveWaitUntil'
		    | 'typeHierarchy/subtypes'
		    | 'typeHierarchy/supertypes'
		    | 'workspaceSymbol/resolve'
		    | 'workspace/diagnostic'
		    | 'workspace/executeCommand'
		    | 'workspace/symbol'
		    | 'workspace/textDocumentContent'
		    | 'workspace/willCreateFiles'
		    | 'workspace/willDeleteFiles'
		    | 'workspace/willRenameFiles'
		```
	**/
	inline public function request_sync(self:nvim.type.vim.lsp.Client, method:nvim.type.vim.lsp.protocol.method.clienttoserver.Request, params:lua.Table.AnyTable, ?timeout_ms:Int, ?bufnr:Int):nvim.helper.Multireturn.Return2<Null<{ @:optional
	var err : Null<nvim.type.lsp.ResponseError>; var result : Any; }>, Null<String>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.clienttoserver.Request> = method;
		final params:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = params;
		return __request_sync(self, method, params, timeout_ms, bufnr);
	}

	/**
		
		 The current pending requests in flight to the server. Entries are key-value
		 pairs with the key being the request id while the value is a table with
		 `type`, `bufnr`, and `method` key-value pairs. `type` is either "pending"
		 for an active request, or "cancel" for a cancel request. It will be
		 "complete" ephemerally while executing |LspRequest| autocmds when replies
		 are received from the server.
	**/
	extern public var requests : lua.Table<Int, { var type : String; var bufnr : Int; var method : String; }>;

	/**
		
		 See [vim.lsp.ClientConfig].
	**/
	@:optional
	extern public var root_dir : Null<String>;

	/**
		
		 RPC client object, for low level interaction with the client.
		 See |vim.lsp.rpc.start()|.
	**/
	extern public var rpc : nvim.type.vim.lsp.rpc.PublicClient;

	/**
		
		 Response from the server sent on `initialize` describing the server's capabilities.
	**/
	@:optional
	extern public var server_capabilities : Null<nvim.type.lsp.ServerCapabilities>;

	/**
		
		 Response from the server sent on `initialize` describing server information (e.g. version).
	**/
	@:optional
	extern public var server_info : Null<nvim.type.lsp.ServerInfo>;

	/**
		
		 See [vim.lsp.ClientConfig].
	**/
	extern public var settings : nvim.type.lsp.LSPObject;

	@:native("stop")
	private extern function __stop(self:nvim.type.vim.lsp.Client, ?force:haxe.extern.EitherType<Bool, Int>):Dynamic;

	/**
		 Stops a client, optionally with force after a timeout.
		
		 By default this sends a "shutdown" request to the server, escalating to force-stop if the server
		 has not exited after `self.exit_timeout` milliseconds (unless `exit_timeout=false`).
		 Calling stop() on a client that was previously requested to shutdown, will escalate to
		 force-stop immediately, regardless of `force` (or `self.exit_timeout` if `force=nil`).
		
		 Note: Forcing shutdown while a server is busy writing out project or index files can lead to
		 file corruption.
		
		@*param* `force` — (default: `self.exit_timeout`) Decides whether to force-stop the server.
		
		 - `false`: Do not force-stop after "shutdown" request.
		 - `nil`: Defaults to `exit_timeout` from |vim.lsp.ClientConfig|.
		 - `true`: Force-stop after "shutdown" request.
		 - number: Wait up to `force` milliseconds before force-stop.
	**/
	inline public function stop(self:nvim.type.vim.lsp.Client, ?force:haxe.extern.EitherType<Bool, Int>):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return __stop(self, force);
	}

	@:native("supports_method")
	private extern function __supports_method(self:nvim.type.vim.lsp.Client, method:haxe.extern.EitherType<nvim.type.vim.lsp.protocol.method.ClientToServer, nvim.type.vim.lsp.protocol.method.Registration>, ?bufnr:Int):Bool;

	/**
		 Checks if a client supports a given method.
		 Always returns true for unknown off-spec methods.
		
		 Note: Some language server capabilities can be file specific.
		
		```lua
		--  LSP Message (direction: clientToServer).
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP Request (direction: clientToServer)
		--  LSP Notification (direction: clientToServer)
		--  Generated by gen_lsp.lua, keep at end of file.
		--  LSP registration methods
		method:
		    | 'callHierarchy/incomingCalls'
		    | 'callHierarchy/outgoingCalls'
		    | 'codeAction/resolve'
		    | 'codeLens/resolve'
		    | 'completionItem/resolve'
		    | 'documentLink/resolve'
		    | 'initialize'
		    | 'inlayHint/resolve'
		    | 'shutdown'
		    | 'textDocument/codeAction'
		    | 'textDocument/codeLens'
		    | 'textDocument/colorPresentation'
		    | 'textDocument/completion'
		    | 'textDocument/declaration'
		    | 'textDocument/definition'
		    | 'textDocument/diagnostic'
		    | 'textDocument/documentColor'
		    | 'textDocument/documentHighlight'
		    | 'textDocument/documentLink'
		    | 'textDocument/documentSymbol'
		    | 'textDocument/foldingRange'
		    | 'textDocument/formatting'
		    | 'textDocument/hover'
		    | 'textDocument/implementation'
		    | 'textDocument/inlayHint'
		    | 'textDocument/inlineCompletion'
		    | 'textDocument/inlineValue'
		    | 'textDocument/linkedEditingRange'
		    | 'textDocument/moniker'
		    | 'textDocument/onTypeFormatting'
		    | 'textDocument/prepareCallHierarchy'
		    | 'textDocument/prepareRename'
		    | 'textDocument/prepareTypeHierarchy'
		    | 'textDocument/rangeFormatting'
		    | 'textDocument/rangesFormatting'
		    | 'textDocument/references'
		    | 'textDocument/rename'
		    | 'textDocument/selectionRange'
		    | 'textDocument/semanticTokens/full'
		    | 'textDocument/semanticTokens/full/delta'
		    | 'textDocument/semanticTokens/range'
		    | 'textDocument/signatureHelp'
		    | 'textDocument/typeDefinition'
		    | 'textDocument/willSaveWaitUntil'
		    | 'typeHierarchy/subtypes'
		    | 'typeHierarchy/supertypes'
		    | 'workspaceSymbol/resolve'
		    | 'workspace/diagnostic'
		    | 'workspace/executeCommand'
		    | 'workspace/symbol'
		    | 'workspace/textDocumentContent'
		    | 'workspace/willCreateFiles'
		    | 'workspace/willDeleteFiles'
		    | 'workspace/willRenameFiles'
		    | '$/cancelRequest'
		    | '$/progress'
		    | '$/setTrace'
		    | 'exit'
		    | 'initialized'
		    | 'notebookDocument/didChange'
		    | 'notebookDocument/didClose'
		    | 'notebookDocument/didOpen'
		    | 'notebookDocument/didSave'
		    | 'textDocument/didChange'
		    | 'textDocument/didClose'
		    | 'textDocument/didOpen'
		    | 'textDocument/didSave'
		    | 'textDocument/willSave'
		    | 'window/workDoneProgress/cancel'
		    | 'workspace/didChangeConfiguration'
		    | 'workspace/didChangeWatchedFiles'
		    | 'workspace/didChangeWorkspaceFolders'
		    | 'workspace/didCreateFiles'
		    | 'workspace/didDeleteFiles'
		    | 'workspace/didRenameFiles'
		    | 'notebookDocument/sync'
		    | 'textDocument/semanticTokens'
		```
	**/
	inline public function supports_method(self:nvim.type.vim.lsp.Client, method:haxe.extern.EitherType<nvim.type.vim.lsp.protocol.method.ClientToServer, nvim.type.vim.lsp.protocol.method.Registration>, ?bufnr:Int):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return __supports_method(self, method, bufnr);
	}

	/**
		
		 See [vim.lsp.ClientConfig].
	**/
	@:optional
	extern public var workspace_folders : Null<lua.Table<Int, nvim.type.lsp.WorkspaceFolder>>;

	@:native("write_error")
	private extern function __write_error(self:nvim.type.vim.lsp.Client, code:Int, err:Any):Dynamic;

	/**
		 Logs the given error to the LSP log and to the error buffer.
		
		@*param* `code` — Error code
		
		@*param* `err` — Error arguments
	**/
	inline private function write_error(self:nvim.type.vim.lsp.Client, code:Int, err:Any):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.Client> = self;
		return __write_error(self, code, err);
	}

}