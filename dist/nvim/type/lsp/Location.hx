package nvim.type.lsp;

/**
	Represents a location inside a resource, such as a line
	inside a text file.
**/
@:structInit class Location {
	extern public var range : nvim.type.lsp.Range;

	extern public var uri : nvim.type.lsp.DocumentUri;

}