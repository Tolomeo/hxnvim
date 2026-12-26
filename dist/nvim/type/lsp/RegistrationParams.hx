package nvim.type.lsp;

@:structInit class RegistrationParams {
	extern public var registrations : lua.Table<Int, nvim.type.lsp.Registration>;

}