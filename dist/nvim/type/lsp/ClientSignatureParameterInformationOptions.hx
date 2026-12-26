package nvim.type.lsp;

@:structInit class ClientSignatureParameterInformationOptions {
	/**
		
		The client supports processing label offsets instead of a
		simple label string.
		
	**/
	@:optional
	extern public var labelOffsetSupport : Null<Bool>;

}