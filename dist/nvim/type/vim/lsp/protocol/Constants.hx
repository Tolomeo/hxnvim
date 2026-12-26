package nvim.type.vim.lsp.protocol;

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

@:structInit class Constants {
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

}