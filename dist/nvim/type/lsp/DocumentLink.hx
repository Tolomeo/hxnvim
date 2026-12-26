package nvim.type.lsp;

/**
	A document link is a range in a text document that links to an internal or external resource, like another
	text document or a web site.
**/
@:structInit class DocumentLink {
	/**
		
		A data entry field that is preserved on a document link between a
		DocumentLinkRequest and a DocumentLinkResolveRequest.
	**/
	@:optional
	extern public var data : Null<nvim.type.lsp.LSPAny>;

	/**
		
		The range this link applies to.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The uri this link points to. If missing a resolve request is sent later.
	**/
	@:optional
	extern public var target : Null<nvim.type.lsp.URI>;

	/**
		
		The tooltip text when you hover over this link.
		
		If a tooltip is provided, is will be displayed in a string that includes instructions on how to
		trigger the link, such as `{0} (ctrl + click)`. The specific instructions vary depending on OS,
		user settings, and localization.
		
	**/
	@:optional
	extern public var tooltip : Null<String>;

}