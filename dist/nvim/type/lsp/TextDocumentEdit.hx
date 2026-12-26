package nvim.type.lsp;

/**
	Describes textual changes on a text document. A TextDocumentEdit describes all changes
	on a document version Si and after they are applied move the document to version Si+1.
	So the creator of a TextDocumentEdit doesn't need to sort the array of edits or do any
	kind of ordering. However the edits must be non overlapping.
**/
@:structInit class TextDocumentEdit {
	/**
		
		The edits to be applied.
		
		client capability.
		
		client capability.
	**/
	extern public var edits : lua.Table<Int, haxe.extern.EitherType<nvim.type.lsp.AnnotatedTextEdit, haxe.extern.EitherType<nvim.type.lsp.SnippetTextEdit, nvim.type.lsp.TextEdit>>>;

	/**
		
		The text document to change.
	**/
	extern public var textDocument : nvim.type.lsp.OptionalVersionedTextDocumentIdentifier;

}