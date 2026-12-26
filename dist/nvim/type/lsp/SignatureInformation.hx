package nvim.type.lsp;

/**
	Represents the signature of something callable. A signature
	can have a label, like a function-name, a doc-comment, and
	a set of parameters.
**/
@:structInit class SignatureInformation {
	/**
		
		The index of the active parameter.
		
		If `null`, no parameter of the signature is active (for example a named
		argument that does not match any declared parameters). This is only valid
		if the client specifies the client capability
		`textDocument.signatureHelp.noActiveParameterSupport === true`
		
		If provided (or `null`), this is used in place of
		`SignatureHelp.activeParameter`.
		
	**/
	@:optional
	extern public var activeParameter : Null<haxe.extern.EitherType<nvim.type.lsp.Null, nvim.type.Uinteger>>;

	/**
		
		The human-readable doc-comment of this signature. Will be shown
		in the UI but can be omitted.
	**/
	@:optional
	extern public var documentation : Null<haxe.extern.EitherType<String, nvim.type.lsp.MarkupContent>>;

	/**
		
		The label of this signature. Will be shown in
		the UI.
	**/
	extern public var label : String;

	/**
		
		The parameters of this signature.
	**/
	@:optional
	extern public var parameters : Null<lua.Table<Int, nvim.type.lsp.ParameterInformation>>;

}