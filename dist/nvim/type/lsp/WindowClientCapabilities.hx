package nvim.type.lsp;

@:structInit class WindowClientCapabilities {
	/**
		
		Capabilities specific to the showDocument request.
		
	**/
	@:optional
	extern public var showDocument : Null<nvim.type.lsp.ShowDocumentClientCapabilities>;

	/**
		
		Capabilities specific to the showMessage request.
		
	**/
	@:optional
	extern public var showMessage : Null<nvim.type.lsp.ShowMessageRequestClientCapabilities>;

	/**
		
		It indicates whether the client supports server initiated
		progress using the `window/workDoneProgress/create` request.
		
		The capability also controls Whether client supports handling
		of progress notifications. If set servers are allowed to report a
		`workDoneProgress` property in the request specific server
		capabilities.
		
	**/
	@:optional
	extern public var workDoneProgress : Null<Bool>;

}