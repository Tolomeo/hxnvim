package nvim.type.lsp;

/**
	Code Lens provider options of a {@link CodeLensRequest}.
**/
@:structInit class CodeLensOptions {
	/**
		
		Code lens has a resolve provider as well.
	**/
	@:optional
	extern public var resolveProvider : Null<Bool>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}