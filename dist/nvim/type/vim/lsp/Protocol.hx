package nvim.type.vim.lsp;

/**
	 A set of predefined code action kinds
**/
@:structInit class CodeActionKind {
	/**
		 Empty kind.
	**/
	extern public var Empty : String;

	/**
		 Base kind for quickfix actions
	**/
	extern public var QuickFix : String;

	/**
		 Base kind for refactoring actions
	**/
	extern public var Refactor : String;

	/**
		 Base kind for refactoring extraction actions
		
		 Example extract actions:
		
		 - Extract method
		 - Extract function
		 - Extract variable
		 - Extract interface from class
		 - ...
	**/
	extern public var RefactorExtract : String;

	/**
		 Base kind for refactoring inline actions
		
		 Example inline actions:
		
		 - Inline function
		 - Inline variable
		 - Inline constant
		 - ...
	**/
	extern public var RefactorInline : String;

	/**
		 Base kind for refactoring rewrite actions
		
		 Example rewrite actions:
		
		 - Convert JavaScript function to class
		 - Add or remove parameter
		 - Encapsulate field
		 - Make method static
		 - Move method to base class
		 - ...
	**/
	extern public var RefactorRewrite : String;

	/**
		 Base kind for source actions
		
		 Source code actions apply to the entire file.
	**/
	extern public var Source : String;

	/**
		 Base kind for an organize imports source action
	**/
	extern public var SourceOrganizeImports : String;

}

/**
	 The reason why code actions were requested.
**/
@:structInit class CodeActionTriggerKind {
	/**
		 Code actions were requested automatically.
		
		 This typically happens when current selection in a file changes, but can
		 also be triggered when file content changes.
	**/
	extern public var Automatic : Int;

	/**
		 Code actions were explicitly requested by the user or by an extension.
	**/
	extern public var Invoked : Int;

}

/**
	 The kind of a completion entry.
**/
@:structInit class CompletionItemKind {
	extern public var Class : Int;

	extern public var Color : Int;

	extern public var Constant : Int;

	extern public var Constructor : Int;

	extern public var Enum : Int;

	extern public var EnumMember : Int;

	extern public var Event : Int;

	extern public var Field : Int;

	extern public var File : Int;

	extern public var Folder : Int;

	extern public var Function : Int;

	extern public var Interface : Int;

	extern public var Keyword : Int;

	extern public var Method : Int;

	extern public var Module : Int;

	extern public var Operator : Int;

	extern public var Property : Int;

	extern public var Reference : Int;

	extern public var Snippet : Int;

	extern public var Struct : Int;

	extern public var Text : Int;

	extern public var TypeParameter : Int;

	extern public var Unit : Int;

	extern public var Value : Int;

	extern public var Variable : Int;

}

/**
	 Completion item tags are extra annotations that tweak the rendering of a
	 completion item
**/
@:structInit class CompletionTag {
	/**
		 Render a completion as obsolete, usually using a strike-out.
	**/
	extern public var Deprecated : Int;

}

/**
	 How a completion was triggered
**/
@:structInit class CompletionTriggerKind {
	/**
		 Completion was triggered by typing an identifier (24x7 code
		 complete), manual invocation (e.g Ctrl+Space) or via API.
	**/
	extern public var Invoked : Int;

	/**
		 Completion was triggered by a trigger character specified by
		 the `triggerCharacters` properties of the `CompletionRegistrationOptions`.
	**/
	extern public var TriggerCharacter : Int;

	/**
		 Completion was re-triggered as the current completion list is incomplete.
	**/
	extern public var TriggerForIncompleteCompletions : Int;

}

@:structInit class DiagnosticSeverity {
	/**
		 Reports an error.
	**/
	extern public var Error : Int;

	/**
		 Reports a hint.
	**/
	extern public var Hint : Int;

	/**
		 Reports an information.
	**/
	extern public var Information : Int;

	/**
		 Reports a warning.
	**/
	extern public var Warning : Int;

}

@:structInit class DiagnosticTag {
	/**
		 Deprecated or obsolete code
	**/
	extern public var Deprecated : Int;

	/**
		 Unused or unnecessary code
	**/
	extern public var Unnecessary : Int;

}

/**
	 A document highlight kind.
**/
@:structInit class DocumentHighlightKind {
	/**
		 Read-access of a symbol, like reading a variable.
	**/
	extern public var Read : Int;

	/**
		 A textual occurrence.
	**/
	extern public var Text : Int;

	/**
		 Write-access of a symbol, like writing to a variable.
	**/
	extern public var Write : Int;

}

@:structInit class ErrorCodes {
	extern public var ContentModified : Int;

	extern public var InternalError : Int;

	extern public var InvalidParams : Int;

	extern public var InvalidRequest : Int;

	extern public var MethodNotFound : Int;

	/**
		 Defined by JSON RPC
	**/
	extern public var ParseError : Int;

	/**
		 Defined by the protocol.
	**/
	extern public var RequestCancelled : Int;

	extern public var RequestFailed : Int;

	extern public var ServerCancelled : Int;

	extern public var ServerNotInitialized : Int;

	extern public var UnknownErrorCode : Int;

}

@:structInit class FailureHandlingKind {
	/**
		 Applying the workspace change is simply aborted if one of the changes provided
		 fails. All operations executed before the failing operation stay executed.
	**/
	extern public var Abort : String;

	/**
		 If the workspace edit contains only textual file changes they are executed transactionally.
		 If resource changes (create, rename or delete file) are part of the change the failure
		 handling strategy is abort.
	**/
	extern public var TextOnlyTransactional : String;

	/**
		 All operations are executed transactionally. That means they either all
		 succeed or no changes at all are applied to the workspace.
	**/
	extern public var Transactional : String;

	/**
		 The client tries to undo the operations already executed. But there is no
		 guarantee that this succeeds.
	**/
	extern public var Undo : String;

}

/**
	 The file event type.
**/
@:structInit class FileChangeType {
	/**
		 The file got changed.
	**/
	extern public var Changed : Int;

	/**
		 The file got created.
	**/
	extern public var Created : Int;

	/**
		 The file got deleted.
	**/
	extern public var Deleted : Int;

}

/**
	 Known error codes for an `InitializeError`;
**/
@:structInit class InitializeError {
	/**
		 If the protocol version provided by the client can't be handled by the server.
		 @deprecated This initialize error got replaced by client capabilities. There is
		 no version handshake in version 3.0x
	**/
	extern public var unknownProtocolVersion : Int;

}

@:structInit class InlineCompletionTriggerKind {
	/**
		 Completion was triggered automatically while editing.
		 It is sufficient to return a single completion item in this case.
	**/
	extern public var Automatic : Int;

	/**
		 Completion was triggered explicitly by a user gesture.
		 Return multiple completion items to enable cycling through them.
	**/
	extern public var Invoked : Int;

}

/**
	 Defines whether the insert text in a completion item should be interpreted as
	 plain text or a snippet.
**/
@:structInit class InsertTextFormat {
	/**
		 The primary text to be inserted is treated as a plain string.
	**/
	extern public var PlainText : Int;

	/**
		 The primary text to be inserted is treated as a snippet.
		
		 A snippet can define tab stops and placeholders with `$1`, `$2`
		 and `${3:foo};`. `$0` defines the final tab stop, it defaults to
		 the end of the snippet. Placeholders with equal identifiers are linked,
		 that is typing in one will update others too.
	**/
	extern public var Snippet : Int;

}

/**
	 Describes the content type that a client supports in various
	 result literals like `Hover`, `ParameterInfo` or `CompletionItem`.
	
	 Please note that `MarkupKinds` must not start with a `$`. This kinds
	 are reserved for internal usage.
**/
@:structInit class MarkupKind {
	/**
		 Markdown is supported as a content format
	**/
	extern public var Markdown : String;

	/**
		 Plain text is supported as a content format
	**/
	extern public var PlainText : String;

}

@:structInit class MessageType {
	/**
		 A debug message.
	**/
	extern public var Debug : Int;

	/**
		 An error message.
	**/
	extern public var Error : Int;

	/**
		 An information message.
	**/
	extern public var Info : Int;

	/**
		 A log message.
	**/
	extern public var Log : Int;

	/**
		 A warning message.
	**/
	extern public var Warning : Int;

}

/**
	 LSP method names.
	See: ~https~ ://microsoft.github.io/language-server-protocol/specification/#metaModel
**/
@:structInit class Methods {
	/**
		 A request to resolve the incoming calls for a given `CallHierarchyItem`.
		 @since 3.16.0
	**/
	extern public var callHierarchy_incomingCalls : String;

	/**
		 A request to resolve the outgoing calls for a given `CallHierarchyItem`.
		 @since 3.16.0
	**/
	extern public var callHierarchy_outgoingCalls : String;

	/**
		 The `client/registerCapability` request is sent from the server to the client to register a new capability
		 handler on the client side.
	**/
	extern public var client_registerCapability : String;

	/**
		 The `client/unregisterCapability` request is sent from the server to the client to unregister a previously registered capability
		 handler on the client side.
	**/
	extern public var client_unregisterCapability : String;

	/**
		 Request to resolve additional information for a given code action.The request's
		 parameter is of type {@link CodeAction} the response
		 is of type {@link CodeAction} or a Thenable that resolves to such.
	**/
	extern public var codeAction_resolve : String;

	/**
		 A request to resolve a command for a given code lens.
	**/
	extern public var codeLens_resolve : String;

	/**
		 Request to resolve additional information for a given completion item.The request's
		 parameter is of type {@link CompletionItem} the response
		 is of type {@link CompletionItem} or a Thenable that resolves to such.
	**/
	extern public var completionItem_resolve : String;

	/**
		 Request to resolve additional information for a given document link. The request's
		 parameter is of type {@link DocumentLink} the response
		 is of type {@link DocumentLink} or a Thenable that resolves to such.
	**/
	extern public var documentLink_resolve : String;

	extern public var dollar_cancelRequest : String;

	extern public var dollar_logTrace : String;

	extern public var dollar_progress : String;

	extern public var dollar_setTrace : String;

	/**
		 The exit event is sent from the client to the server to
		 ask the server to exit its process.
	**/
	extern public var exit : String;

	/**
		 The initialize request is sent from the client to the server.
		 It is sent once as the request after starting up the server.
		 The requests parameter is of type {@link InitializeParams}
		 the response if of type {@link InitializeResult} of a Thenable that
		 resolves to such.
	**/
	extern public var initialize : String;

	/**
		 The initialized notification is sent from the client to the
		 server after the client is fully initialized and the server
		 is allowed to send requests from the server to the client.
	**/
	extern public var initialized : String;

	/**
		 A request to resolve additional properties for an inlay hint.
		 The request's parameter is of type {@link InlayHint}, the response is
		 of type {@link InlayHint} or a Thenable that resolves to such.
		 @since 3.17.0
	**/
	extern public var inlayHint_resolve : String;

	extern public var notebookDocument_didChange : String;

	/**
		 A notification sent when a notebook closes.
		 @since 3.17.0
	**/
	extern public var notebookDocument_didClose : String;

	/**
		 A notification sent when a notebook opens.
		 @since 3.17.0
	**/
	extern public var notebookDocument_didOpen : String;

	/**
		 A notification sent when a notebook document is saved.
		 @since 3.17.0
	**/
	extern public var notebookDocument_didSave : String;

	/**
		 A shutdown request is sent from the client to the server.
		 It is sent once when the client decides to shutdown the
		 server. The only notification that is sent after a shutdown request
		 is the exit event.
	**/
	extern public var shutdown : String;

	/**
		 The telemetry event notification is sent from the server to the client to ask
		 the client to log telemetry data.
	**/
	extern public var telemetry_event : String;

	/**
		 A request to provide commands for the given text document and range.
	**/
	extern public var textDocument_codeAction : String;

	/**
		 A request to provide code lens for the given text document.
	**/
	extern public var textDocument_codeLens : String;

	/**
		 A request to list all presentation for a color. The request's
		 parameter is of type {@link ColorPresentationParams} the
		 response is of type {@link ColorInformation ColorInformation[]} or a Thenable
		 that resolves to such.
	**/
	extern public var textDocument_colorPresentation : String;

	/**
		 Request to request completion at a given text document position. The request's
		 parameter is of type {@link TextDocumentPosition} the response
		 is of type {@link CompletionItem CompletionItem[]} or {@link CompletionList}
		 or a Thenable that resolves to such.
		 The request can delay the computation of the {@link CompletionItem.detail `detail`}
		 and {@link CompletionItem.documentation `documentation`} properties to the `completionItem/resolve`
		 request. However, properties that are needed for the initial sorting and filtering, like `sortText`,
		 `filterText`, `insertText`, and `textEdit`, must not be changed during resolve.
	**/
	extern public var textDocument_completion : String;

	/**
		 A request to resolve the type definition locations of a symbol at a given text
		 document position. The request's parameter is of type {@link TextDocumentPositionParams}
		 the response is of type {@link Declaration} or a typed array of {@link DeclarationLink}
		 or a Thenable that resolves to such.
	**/
	extern public var textDocument_declaration : String;

	/**
		 A request to resolve the definition location of a symbol at a given text
		 document position. The request's parameter is of type {@link TextDocumentPosition}
		 the response is of either type {@link Definition} or a typed array of
		 {@link DefinitionLink} or a Thenable that resolves to such.
	**/
	extern public var textDocument_definition : String;

	/**
		 The document diagnostic request definition.
		 @since 3.17.0
	**/
	extern public var textDocument_diagnostic : String;

	/**
		 The document change notification is sent from the client to the server to signal
		 changes to a text document.
	**/
	extern public var textDocument_didChange : String;

	/**
		 The document close notification is sent from the client to the server when
		 the document got closed in the client. The document's truth now exists where
		 the document's uri points to (e.g. if the document's uri is a file uri the
		 truth now exists on disk). As with the open notification the close notification
		 is about managing the document's content. Receiving a close notification
		 doesn't mean that the document was open in an editor before. A close
		 notification requires a previous open notification to be sent.
	**/
	extern public var textDocument_didClose : String;

	/**
		 The document open notification is sent from the client to the server to signal
		 newly opened text documents. The document's truth is now managed by the client
		 and the server must not try to read the document's truth using the document's
		 uri. Open in this sense means it is managed by the client. It doesn't necessarily
		 mean that its content is presented in an editor. An open notification must not
		 be sent more than once without a corresponding close notification send before.
		 This means open and close notification must be balanced and the max open count
		 is one.
	**/
	extern public var textDocument_didOpen : String;

	/**
		 The document save notification is sent from the client to the server when
		 the document got saved in the client.
	**/
	extern public var textDocument_didSave : String;

	/**
		 A request to list all color symbols found in a given text document. The request's
		 parameter is of type {@link DocumentColorParams} the
		 response is of type {@link ColorInformation ColorInformation[]} or a Thenable
		 that resolves to such.
	**/
	extern public var textDocument_documentColor : String;

	/**
		 Request to resolve a {@link DocumentHighlight} for a given
		 text document position. The request's parameter is of type {@link TextDocumentPosition}
		 the request response is an array of type {@link DocumentHighlight}
		 or a Thenable that resolves to such.
	**/
	extern public var textDocument_documentHighlight : String;

	/**
		 A request to provide document links
	**/
	extern public var textDocument_documentLink : String;

	/**
		 A request to list all symbols found in a given text document. The request's
		 parameter is of type {@link TextDocumentIdentifier} the
		 response is of type {@link SymbolInformation SymbolInformation[]} or a Thenable
		 that resolves to such.
	**/
	extern public var textDocument_documentSymbol : String;

	/**
		 A request to provide folding ranges in a document. The request's
		 parameter is of type {@link FoldingRangeParams}, the
		 response is of type {@link FoldingRangeList} or a Thenable
		 that resolves to such.
	**/
	extern public var textDocument_foldingRange : String;

	/**
		 A request to format a whole document.
	**/
	extern public var textDocument_formatting : String;

	/**
		 Request to request hover information at a given text document position. The request's
		 parameter is of type {@link TextDocumentPosition} the response is of
		 type {@link Hover} or a Thenable that resolves to such.
	**/
	extern public var textDocument_hover : String;

	/**
		 A request to resolve the implementation locations of a symbol at a given text
		 document position. The request's parameter is of type {@link TextDocumentPositionParams}
		 the response is of type {@link Definition} or a Thenable that resolves to such.
	**/
	extern public var textDocument_implementation : String;

	/**
		 A request to provide inlay hints in a document. The request's parameter is of
		 type {@link InlayHintsParams}, the response is of type
		 {@link InlayHint InlayHint[]} or a Thenable that resolves to such.
		 @since 3.17.0
	**/
	extern public var textDocument_inlayHint : String;

	/**
		 A request to provide inline completions in a document. The request's parameter is of
		 type {@link InlineCompletionParams}, the response is of type
		 {@link InlineCompletion InlineCompletion[]} or a Thenable that resolves to such.
		 @since 3.18.0
		 @proposed
	**/
	extern public var textDocument_inlineCompletion : String;

	/**
		 A request to provide inline values in a document. The request's parameter is of
		 type {@link InlineValueParams}, the response is of type
		 {@link InlineValue InlineValue[]} or a Thenable that resolves to such.
		 @since 3.17.0
	**/
	extern public var textDocument_inlineValue : String;

	/**
		 A request to provide ranges that can be edited together.
		 @since 3.16.0
	**/
	extern public var textDocument_linkedEditingRange : String;

	/**
		 A request to get the moniker of a symbol at a given text document position.
		 The request parameter is of type {@link TextDocumentPositionParams}.
		 The response is of type {@link Moniker Moniker[]} or `null`.
	**/
	extern public var textDocument_moniker : String;

	/**
		 A request to format a document on type.
	**/
	extern public var textDocument_onTypeFormatting : String;

	/**
		 A request to result a `CallHierarchyItem` in a document at a given position.
		 Can be used as an input to an incoming or outgoing call hierarchy.
		 @since 3.16.0
	**/
	extern public var textDocument_prepareCallHierarchy : String;

	/**
		 A request to test and perform the setup necessary for a rename.
		 @since 3.16 - support for default behavior
	**/
	extern public var textDocument_prepareRename : String;

	/**
		 A request to result a `TypeHierarchyItem` in a document at a given position.
		 Can be used as an input to a subtypes or supertypes type hierarchy.
		 @since 3.17.0
	**/
	extern public var textDocument_prepareTypeHierarchy : String;

	/**
		 Diagnostics notification are sent from the server to the client to signal
		 results of validation runs.
	**/
	extern public var textDocument_publishDiagnostics : String;

	/**
		 A request to format a range in a document.
	**/
	extern public var textDocument_rangeFormatting : String;

	/**
		 A request to format ranges in a document.
		 @since 3.18.0
		 @proposed
	**/
	extern public var textDocument_rangesFormatting : String;

	/**
		 A request to resolve project-wide references for the symbol denoted
		 by the given text document position. The request's parameter is of
		 type {@link ReferenceParams} the response is of type
		 {@link Location Location[]} or a Thenable that resolves to such.
	**/
	extern public var textDocument_references : String;

	/**
		 A request to rename a symbol.
	**/
	extern public var textDocument_rename : String;

	/**
		 A request to provide selection ranges in a document. The request's
		 parameter is of type {@link SelectionRangeParams}, the
		 response is of type {@link SelectionRange SelectionRange[]} or a Thenable
		 that resolves to such.
	**/
	extern public var textDocument_selectionRange : String;

	/**
		 @since 3.16.0
	**/
	extern public var textDocument_semanticTokens_full : String;

	/**
		 @since 3.16.0
	**/
	extern public var textDocument_semanticTokens_full_delta : String;

	/**
		 @since 3.16.0
	**/
	extern public var textDocument_semanticTokens_range : String;

	extern public var textDocument_signatureHelp : String;

	/**
		 A request to resolve the type definition locations of a symbol at a given text
		 document position. The request's parameter is of type {@link TextDocumentPositionParams}
		 the response is of type {@link Definition} or a Thenable that resolves to such.
	**/
	extern public var textDocument_typeDefinition : String;

	/**
		 A document will save notification is sent from the client to the server before
		 the document is actually saved.
	**/
	extern public var textDocument_willSave : String;

	/**
		 A document will save request is sent from the client to the server before
		 the document is actually saved. The request can return an array of TextEdits
		 which will be applied to the text document before it is saved. Please note that
		 clients might drop results if computing the text edits took too long or if a
		 server constantly fails on this request. This is done to keep the save fast and
		 reliable.
	**/
	extern public var textDocument_willSaveWaitUntil : String;

	/**
		 A request to resolve the subtypes for a given `TypeHierarchyItem`.
		 @since 3.17.0
	**/
	extern public var typeHierarchy_subtypes : String;

	/**
		 A request to resolve the supertypes for a given `TypeHierarchyItem`.
		 @since 3.17.0
	**/
	extern public var typeHierarchy_supertypes : String;

	/**
		 The log message notification is sent from the server to the client to ask
		 the client to log a particular message.
	**/
	extern public var window_logMessage : String;

	/**
		 A request to show a document. This request might open an
		 external program depending on the value of the URI to open.
		 For example a request to open `https://code.visualstudio.com/`
		 will very likely open the URI in a WEB browser.
		 @since 3.16.0
	**/
	extern public var window_showDocument : String;

	/**
		 The show message notification is sent from a server to a client to ask
		 the client to display a particular message in the user interface.
	**/
	extern public var window_showMessage : String;

	/**
		 The show message request is sent from the server to the client to show a message
		 and a set of options actions to the user.
	**/
	extern public var window_showMessageRequest : String;

	/**
		 The `window/workDoneProgress/cancel` notification is sent from  the client to the server to cancel a progress
		 initiated on the server side.
	**/
	extern public var window_workDoneProgress_cancel : String;

	/**
		 The `window/workDoneProgress/create` request is sent from the server to the client to initiate progress
		 reporting from the server.
	**/
	extern public var window_workDoneProgress_create : String;

	/**
		 A request to resolve the range inside the workspace
		 symbol's location.
		 @since 3.17.0
	**/
	extern public var workspaceSymbol_resolve : String;

	/**
		 A request sent from the server to the client to modified certain resources.
	**/
	extern public var workspace_applyEdit : String;

	/**
		 A request to refresh all code actions
		 @since 3.16.0
	**/
	extern public var workspace_codeLens_refresh : String;

	/**
		 The 'workspace/configuration' request is sent from the server to the client to fetch a certain
		 configuration setting.
		 This pull model replaces the old push model were the client signaled configuration change via an
		 event. If the server still needs to react to configuration changes (since the server caches the
		 result of `workspace/configuration` requests) the server should register for an empty configuration
		 change event and empty the cache if such an event is received.
	**/
	extern public var workspace_configuration : String;

	/**
		 The workspace diagnostic request definition.
		 @since 3.17.0
	**/
	extern public var workspace_diagnostic : String;

	/**
		 The diagnostic refresh request definition.
		 @since 3.17.0
	**/
	extern public var workspace_diagnostic_refresh : String;

	/**
		 The configuration change notification is sent from the client to the server
		 when the client's configuration has changed. The notification contains
		 the changed configuration as defined by the language client.
	**/
	extern public var workspace_didChangeConfiguration : String;

	/**
		 The watched files notification is sent from the client to the server when
		 the client detects changes to file watched by the language client.
	**/
	extern public var workspace_didChangeWatchedFiles : String;

	/**
		 The `workspace/didChangeWorkspaceFolders` notification is sent from the client to the server when the workspace
		 folder configuration changes.
	**/
	extern public var workspace_didChangeWorkspaceFolders : String;

	/**
		 The did create files notification is sent from the client to the server when
		 files were created from within the client.
		 @since 3.16.0
	**/
	extern public var workspace_didCreateFiles : String;

	/**
		 The will delete files request is sent from the client to the server before files are actually
		 deleted as long as the deletion is triggered from within the client.
		 @since 3.16.0
	**/
	extern public var workspace_didDeleteFiles : String;

	/**
		 The did rename files notification is sent from the client to the server when
		 files were renamed from within the client.
		 @since 3.16.0
	**/
	extern public var workspace_didRenameFiles : String;

	/**
		 A request send from the client to the server to execute a command. The request might return
		 a workspace edit which the client will apply to the workspace.
	**/
	extern public var workspace_executeCommand : String;

	/**
		 @since 3.18.0
		 @proposed
	**/
	extern public var workspace_foldingRange_refresh : String;

	/**
		 @since 3.17.0
	**/
	extern public var workspace_inlayHint_refresh : String;

	/**
		 @since 3.17.0
	**/
	extern public var workspace_inlineValue_refresh : String;

	/**
		 @since 3.16.0
	**/
	extern public var workspace_semanticTokens_refresh : String;

	/**
		 A request to list project-wide symbols matching the query string given
		 by the {@link WorkspaceSymbolParams}. The response is
		 of type {@link SymbolInformation SymbolInformation[]} or a Thenable that
		 resolves to such.
		 @since 3.17.0 - support for WorkspaceSymbol in the returned data. Clients
		  need to advertise support for WorkspaceSymbols via the client capability
		  `workspace.symbol.resolveSupport`.
	**/
	extern public var workspace_symbol : String;

	/**
		 The `workspace/textDocumentContent` request is sent from the client to the
		 server to request the content of a text document.
		 @since 3.18.0
		 @proposed
	**/
	extern public var workspace_textDocumentContent : String;

	/**
		 The `workspace/textDocumentContent` request is sent from the server to the client to refresh
		 the content of a specific text document.
		 @since 3.18.0
		 @proposed
	**/
	extern public var workspace_textDocumentContent_refresh : String;

	/**
		 The will create files request is sent from the client to the server before files are actually
		 created as long as the creation is triggered from within the client.
		 The request can return a `WorkspaceEdit` which will be applied to workspace before the
		 files are created. Hence the `WorkspaceEdit` can not manipulate the content of the file
		 to be created.
		 @since 3.16.0
	**/
	extern public var workspace_willCreateFiles : String;

	/**
		 The did delete files notification is sent from the client to the server when
		 files were deleted from within the client.
		 @since 3.16.0
	**/
	extern public var workspace_willDeleteFiles : String;

	/**
		 The will rename files request is sent from the client to the server before files are actually
		 renamed as long as the rename is triggered from within the client.
		 @since 3.16.0
	**/
	extern public var workspace_willRenameFiles : String;

	/**
		 The `workspace/workspaceFolders` is sent from the server to the client to fetch the open workspace folders.
	**/
	extern public var workspace_workspaceFolders : String;

}

@:structInit class ResourceOperationKind {
	/**
		 Supports creating new files and folders.
	**/
	extern public var Create : String;

	/**
		 Supports deleting existing files and folders.
	**/
	extern public var Delete : String;

	/**
		 Supports renaming existing files and folders.
	**/
	extern public var Rename : String;

}

/**
	 A symbol kind.
**/
@:structInit class SymbolKind {
	extern public var Array : Int;

	extern public var Boolean : Int;

	extern public var Class : Int;

	extern public var Constant : Int;

	extern public var Constructor : Int;

	extern public var Enum : Int;

	extern public var EnumMember : Int;

	extern public var Event : Int;

	extern public var Field : Int;

	extern public var File : Int;

	extern public var Function : Int;

	extern public var Interface : Int;

	extern public var Key : Int;

	extern public var Method : Int;

	extern public var Module : Int;

	extern public var Namespace : Int;

	extern public var Null : Int;

	extern public var Number : Int;

	extern public var Object : Int;

	extern public var Operator : Int;

	extern public var Package : Int;

	extern public var Property : Int;

	extern public var String : Int;

	extern public var Struct : Int;

	extern public var TypeParameter : Int;

	extern public var Variable : Int;

}

/**
	 Extra annotations that tweak the rendering of a symbol.
**/
@:structInit class SymbolTag {
	extern public var Deprecated : Int;

}

/**
	 Represents reasons why a text document is saved.
**/
@:structInit class TextDocumentSaveReason {
	/**
		 Automatic after a delay.
	**/
	extern public var AfterDelay : Int;

	/**
		 When the editor lost focus.
	**/
	extern public var FocusOut : Int;

	/**
		 Manually triggered, e.g. by the user pressing save, by starting debugging,
		 or by an API call.
	**/
	extern public var Manual : Int;

}

/**
	 Defines how the host (editor) should sync document changes to the language server.
**/
@:structInit class TextDocumentSyncKind {
	/**
		 Documents are synced by always sending the full content
		 of the document.
	**/
	extern public var Full : Int;

	/**
		 Documents are synced by sending the full content on open.
		 After that only incremental updates to the document are
		 send.
	**/
	extern public var Incremental : Int;

	/**
		 Documents should not be synced at all.
	**/
	extern public var None : Int;

}

@:structInit class WatchKind {
	/**
		 Interested in change events
	**/
	extern public var Change : Int;

	/**
		 Interested in create events.
	**/
	extern public var Create : Int;

	/**
		 Interested in delete events
	**/
	extern public var Delete : Int;

}

/**
	 stylua: ignore start
	 Generated by gen_lsp.lua, keep at end of file.
**/
@:structInit class MethodSupportsDynamicRegistration {
	extern public var notebookDocument/didChange : String;

	extern public var notebookDocument/didClose : String;

	extern public var notebookDocument/didOpen : String;

	extern public var notebookDocument/didSave : String;

	extern public var textDocument/codeAction : String;

	extern public var textDocument/codeLens : String;

	extern public var textDocument/colorPresentation : String;

	extern public var textDocument/completion : String;

	extern public var textDocument/declaration : String;

	extern public var textDocument/definition : String;

	extern public var textDocument/diagnostic : String;

	extern public var textDocument/didChange : String;

	extern public var textDocument/didClose : String;

	extern public var textDocument/didOpen : String;

	extern public var textDocument/didSave : String;

	extern public var textDocument/documentColor : String;

	extern public var textDocument/documentHighlight : String;

	extern public var textDocument/documentLink : String;

	extern public var textDocument/documentSymbol : String;

	extern public var textDocument/foldingRange : String;

	extern public var textDocument/formatting : String;

	extern public var textDocument/hover : String;

	extern public var textDocument/implementation : String;

	extern public var textDocument/inlayHint : String;

	extern public var textDocument/inlineCompletion : String;

	extern public var textDocument/inlineValue : String;

	extern public var textDocument/linkedEditingRange : String;

	extern public var textDocument/moniker : String;

	extern public var textDocument/onTypeFormatting : String;

	extern public var textDocument/prepareCallHierarchy : String;

	extern public var textDocument/prepareTypeHierarchy : String;

	extern public var textDocument/rangeFormatting : String;

	extern public var textDocument/rangesFormatting : String;

	extern public var textDocument/references : String;

	extern public var textDocument/rename : String;

	extern public var textDocument/selectionRange : String;

	extern public var textDocument/semanticTokens/full : String;

	extern public var textDocument/semanticTokens/full/delta : String;

	extern public var textDocument/semanticTokens/range : String;

	extern public var textDocument/signatureHelp : String;

	extern public var textDocument/typeDefinition : String;

	extern public var textDocument/willSave : String;

	extern public var textDocument/willSaveWaitUntil : String;

	extern public var workspace/didChangeConfiguration : String;

	extern public var workspace/didChangeWatchedFiles : String;

	extern public var workspace/didChangeWorkspaceFolders : String;

	extern public var workspace/didCreateFiles : String;

	extern public var workspace/didDeleteFiles : String;

	extern public var workspace/didRenameFiles : String;

	extern public var workspace/executeCommand : String;

	extern public var workspace/symbol : String;

	extern public var workspace/textDocumentContent : String;

	extern public var workspace/willCreateFiles : String;

	extern public var workspace/willDeleteFiles : String;

	extern public var workspace/willRenameFiles : String;

}

/**
	 stylua: ignore start
	 Generated by gen_lsp.lua, keep at end of file.
**/
@:structInit class MethodSupportsStaticRegistration {
	extern public var textDocument/codeAction : String;

	extern public var textDocument/codeLens : String;

	extern public var textDocument/colorPresentation : String;

	extern public var textDocument/completion : String;

	extern public var textDocument/declaration : String;

	extern public var textDocument/definition : String;

	extern public var textDocument/diagnostic : String;

	extern public var textDocument/didChange : String;

	extern public var textDocument/documentColor : String;

	extern public var textDocument/documentHighlight : String;

	extern public var textDocument/documentLink : String;

	extern public var textDocument/documentSymbol : String;

	extern public var textDocument/foldingRange : String;

	extern public var textDocument/formatting : String;

	extern public var textDocument/hover : String;

	extern public var textDocument/implementation : String;

	extern public var textDocument/inlayHint : String;

	extern public var textDocument/inlineCompletion : String;

	extern public var textDocument/inlineValue : String;

	extern public var textDocument/linkedEditingRange : String;

	extern public var textDocument/moniker : String;

	extern public var textDocument/onTypeFormatting : String;

	extern public var textDocument/prepareCallHierarchy : String;

	extern public var textDocument/prepareTypeHierarchy : String;

	extern public var textDocument/rangeFormatting : String;

	extern public var textDocument/references : String;

	extern public var textDocument/rename : String;

	extern public var textDocument/selectionRange : String;

	extern public var textDocument/semanticTokens/full : String;

	extern public var textDocument/signatureHelp : String;

	extern public var textDocument/typeDefinition : String;

	extern public var workspace/executeCommand : String;

	extern public var workspace/symbol : String;

}

/**
	 stylua: ignore start
	 Generated by gen_lsp.lua, keep at end of file.
	 These methods have no registration options but can still be registered dynamically.
**/
@:structInit class MethodsWithNoRegistrationOptions {
	extern public var workspace/didChangeWorkspaceFolders : String;

}

/**
	 stylua: ignore start
	 Generated by gen_lsp.lua, keep at end of file.
	 Maps method names to the required client capability
	TODO: also has workspace/* items because spec lacks a top-level "workspaceProvider"
**/
@:structInit class ProviderToClientRegistration {
	extern public var callHierarchyProvider : String;

	extern public var codeActionProvider : String;

	extern public var codeLensProvider : String;

	extern public var colorProvider : String;

	extern public var completionProvider : String;

	extern public var declarationProvider : String;

	extern public var definitionProvider : String;

	extern public var diagnosticProvider : String;

	extern public var documentFormattingProvider : String;

	extern public var documentHighlightProvider : String;

	extern public var documentLinkProvider : String;

	extern public var documentOnTypeFormattingProvider : String;

	extern public var documentRangeFormattingProvider : String;

	extern public var documentSymbolProvider : String;

	extern public var executeCommandProvider : String;

	extern public var foldingRangeProvider : String;

	extern public var hoverProvider : String;

	extern public var implementationProvider : String;

	extern public var inlayHintProvider : String;

	extern public var inlineCompletionProvider : String;

	extern public var inlineValueProvider : String;

	extern public var linkedEditingRangeProvider : String;

	extern public var monikerProvider : String;

	extern public var referencesProvider : String;

	extern public var renameProvider : String;

	extern public var selectionRangeProvider : String;

	extern public var semanticTokensProvider : String;

	extern public var signatureHelpProvider : String;

	extern public var textDocumentSync : String;

	extern public var typeDefinitionProvider : String;

	extern public var typeHierarchyProvider : String;

	extern public var workspace/didChangeConfiguration : String;

	extern public var workspace/didChangeWatchedFiles : String;

	extern public var workspace/didCreateFiles : String;

	extern public var workspace/didDeleteFiles : String;

	extern public var workspace/didRenameFiles : String;

	extern public var workspace/textDocumentContent : String;

	extern public var workspace/willCreateFiles : String;

	extern public var workspace/willDeleteFiles : String;

	extern public var workspace/willRenameFiles : String;

	extern public var workspaceSymbolProvider : String;

}

/**
	 stylua: ignore start
	 Generated by gen_lsp.lua, keep at end of file.
	 Maps method names to the required server capability
	 A server capability equal to the method means there is no related server capability
**/
@:structInit class RequestNameToServerCapability {
	extern public var $/cancelRequest : String;

	extern public var $/logTrace : String;

	extern public var $/progress : String;

	extern public var $/setTrace : String;

	extern public var callHierarchy/incomingCalls : String;

	extern public var callHierarchy/outgoingCalls : String;

	extern public var client/registerCapability : String;

	extern public var client/unregisterCapability : String;

	extern public var codeAction/resolve : String;

	extern public var codeLens/resolve : String;

	extern public var completionItem/resolve : String;

	extern public var documentLink/resolve : String;

	extern public var exit : String;

	extern public var initialize : String;

	extern public var initialized : String;

	extern public var inlayHint/resolve : String;

	extern public var notebookDocument/didChange : String;

	extern public var notebookDocument/didClose : String;

	extern public var notebookDocument/didOpen : String;

	extern public var notebookDocument/didSave : String;

	extern public var shutdown : String;

	extern public var telemetry/event : String;

	extern public var textDocument/codeAction : String;

	extern public var textDocument/codeLens : String;

	extern public var textDocument/colorPresentation : String;

	extern public var textDocument/completion : String;

	extern public var textDocument/declaration : String;

	extern public var textDocument/definition : String;

	extern public var textDocument/diagnostic : String;

	extern public var textDocument/didChange : String;

	extern public var textDocument/didClose : String;

	extern public var textDocument/didOpen : String;

	extern public var textDocument/didSave : String;

	extern public var textDocument/documentColor : String;

	extern public var textDocument/documentHighlight : String;

	extern public var textDocument/documentLink : String;

	extern public var textDocument/documentSymbol : String;

	extern public var textDocument/foldingRange : String;

	extern public var textDocument/formatting : String;

	extern public var textDocument/hover : String;

	extern public var textDocument/implementation : String;

	extern public var textDocument/inlayHint : String;

	extern public var textDocument/inlineCompletion : String;

	extern public var textDocument/inlineValue : String;

	extern public var textDocument/linkedEditingRange : String;

	extern public var textDocument/moniker : String;

	extern public var textDocument/onTypeFormatting : String;

	extern public var textDocument/prepareCallHierarchy : String;

	extern public var textDocument/prepareRename : String;

	extern public var textDocument/prepareTypeHierarchy : String;

	extern public var textDocument/publishDiagnostics : String;

	extern public var textDocument/rangeFormatting : String;

	extern public var textDocument/rangesFormatting : String;

	extern public var textDocument/references : String;

	extern public var textDocument/rename : String;

	extern public var textDocument/selectionRange : String;

	extern public var textDocument/semanticTokens : String;

	extern public var textDocument/semanticTokens/full : String;

	extern public var textDocument/semanticTokens/full/delta : String;

	extern public var textDocument/semanticTokens/range : String;

	extern public var textDocument/signatureHelp : String;

	extern public var textDocument/typeDefinition : String;

	extern public var textDocument/willSave : String;

	extern public var textDocument/willSaveWaitUntil : String;

	extern public var typeHierarchy/subtypes : String;

	extern public var typeHierarchy/supertypes : String;

	extern public var window/logMessage : String;

	extern public var window/showDocument : String;

	extern public var window/showMessage : String;

	extern public var window/showMessageRequest : String;

	extern public var window/workDoneProgress/cancel : String;

	extern public var window/workDoneProgress/create : String;

	extern public var workspace/applyEdit : String;

	extern public var workspace/codeLens/refresh : String;

	extern public var workspace/configuration : String;

	extern public var workspace/diagnostic : String;

	extern public var workspace/diagnostic/refresh : String;

	extern public var workspace/didChangeConfiguration : String;

	extern public var workspace/didChangeWatchedFiles : String;

	extern public var workspace/didChangeWorkspaceFolders : String;

	extern public var workspace/didCreateFiles : String;

	extern public var workspace/didDeleteFiles : String;

	extern public var workspace/didRenameFiles : String;

	extern public var workspace/executeCommand : String;

	extern public var workspace/foldingRange/refresh : String;

	extern public var workspace/inlayHint/refresh : String;

	extern public var workspace/inlineValue/refresh : String;

	extern public var workspace/semanticTokens/refresh : String;

	extern public var workspace/symbol : String;

	extern public var workspace/textDocumentContent : String;

	extern public var workspace/textDocumentContent/refresh : String;

	extern public var workspace/willCreateFiles : String;

	extern public var workspace/willDeleteFiles : String;

	extern public var workspace/willRenameFiles : String;

	extern public var workspace/workspaceFolders : String;

	extern public var workspaceSymbol/resolve : String;

}

/**
	 Protocol for the Microsoft Language Server Protocol (mslsp)
**/
@:structInit class Protocol {
	/**
		 A set of predefined code action kinds
	**/
	extern public var CodeActionKind : CodeActionKind;

	/**
		 The reason why code actions were requested.
	**/
	extern public var CodeActionTriggerKind : CodeActionTriggerKind;

	/**
		 The kind of a completion entry.
	**/
	extern public var CompletionItemKind : CompletionItemKind;

	/**
		 Completion item tags are extra annotations that tweak the rendering of a
		 completion item
	**/
	extern public var CompletionTag : CompletionTag;

	/**
		 How a completion was triggered
	**/
	extern public var CompletionTriggerKind : CompletionTriggerKind;

	extern public var DiagnosticSeverity : DiagnosticSeverity;

	extern public var DiagnosticTag : DiagnosticTag;

	/**
		 A document highlight kind.
	**/
	extern public var DocumentHighlightKind : DocumentHighlightKind;

	extern public var ErrorCodes : ErrorCodes;

	extern public var FailureHandlingKind : FailureHandlingKind;

	/**
		 The file event type.
	**/
	extern public var FileChangeType : FileChangeType;

	/**
		 Known error codes for an `InitializeError`;
	**/
	extern public var InitializeError : InitializeError;

	extern public var InlineCompletionTriggerKind : InlineCompletionTriggerKind;

	/**
		 Defines whether the insert text in a completion item should be interpreted as
		 plain text or a snippet.
	**/
	extern public var InsertTextFormat : InsertTextFormat;

	/**
		 Describes the content type that a client supports in various
		 result literals like `Hover`, `ParameterInfo` or `CompletionItem`.
		
		 Please note that `MarkupKinds` must not start with a `$`. This kinds
		 are reserved for internal usage.
	**/
	extern public var MarkupKind : MarkupKind;

	extern public var MessageType : MessageType;

	/**
		 LSP method names.
		See: ~https~ ://microsoft.github.io/language-server-protocol/specification/#metaModel
	**/
	extern public var Methods : Methods;

	extern public var ResourceOperationKind : ResourceOperationKind;

	/**
		 A symbol kind.
	**/
	extern public var SymbolKind : SymbolKind;

	/**
		 Extra annotations that tweak the rendering of a symbol.
	**/
	extern public var SymbolTag : SymbolTag;

	/**
		 Represents reasons why a text document is saved.
	**/
	extern public var TextDocumentSaveReason : TextDocumentSaveReason;

	/**
		 Defines how the host (editor) should sync document changes to the language server.
	**/
	extern public var TextDocumentSyncKind : TextDocumentSyncKind;

	extern public var WatchKind : WatchKind;

	/**
		 stylua: ignore start
		 Generated by gen_lsp.lua, keep at end of file.
	**/
	extern public var _method_supports_dynamic_registration : MethodSupportsDynamicRegistration;

	/**
		 stylua: ignore start
		 Generated by gen_lsp.lua, keep at end of file.
	**/
	extern public var _method_supports_static_registration : MethodSupportsStaticRegistration;

	/**
		 stylua: ignore start
		 Generated by gen_lsp.lua, keep at end of file.
		 These methods have no registration options but can still be registered dynamically.
	**/
	extern public var _methods_with_no_registration_options : MethodsWithNoRegistrationOptions;

	/**
		 stylua: ignore start
		 Generated by gen_lsp.lua, keep at end of file.
		 Maps method names to the required client capability
		TODO: also has workspace/* items because spec lacks a top-level "workspaceProvider"
	**/
	extern public var _provider_to_client_registration : ProviderToClientRegistration;

	/**
		 stylua: ignore start
		 Generated by gen_lsp.lua, keep at end of file.
		 Maps method names to the required server capability
		 A server capability equal to the method means there is no related server capability
	**/
	extern public var _request_name_to_server_capability : RequestNameToServerCapability;

	/**
		 Gets a new ClientCapabilities object describing the LSP client
		 capabilities.
	**/
	@:luaDotMethod
	extern public function make_client_capabilities():nvim.type.lsp.ClientCapabilities;

	@:native("resolve_capabilities")
	@:luaDotMethod
	private extern function __resolve_capabilities(server_capabilities:lua.Table.AnyTable):Null<nvim.type.lsp.ServerCapabilities>;

	/**
		 Creates a normalized object describing LSP server capabilities.
		
		@*param* `server_capabilities` — Table of capabilities supported by the server
		
		@*return* — : Normalized table of capabilities
	**/
	inline public function resolve_capabilities(server_capabilities:lua.Table.AnyTable):Null<nvim.type.lsp.ServerCapabilities> {
		final server_capabilities:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = server_capabilities;
		return __resolve_capabilities(server_capabilities);
	}

}