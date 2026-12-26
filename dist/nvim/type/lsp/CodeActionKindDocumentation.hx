package nvim.type.lsp;

/**
	Documentation for a class of code actions.
	
**/
@:structInit class CodeActionKindDocumentation {
	/**
		
		Command that is ued to display the documentation to the user.
		
		The title of this documentation code action is taken from {@linkcode Command.title}
	**/
	extern public var command : nvim.type.lsp.Command;

	/**
		
		The kind of the code action being documented.
		
		If the kind is generic, such as `CodeActionKind.Refactor`, the documentation will be shown whenever any
		refactorings are returned. If the kind if more specific, such as `CodeActionKind.RefactorExtract`, the
		documentation will only be shown when extract refactoring code actions are returned.
	**/
	extern public var kind : nvim.type.lsp.CodeActionKind;

}