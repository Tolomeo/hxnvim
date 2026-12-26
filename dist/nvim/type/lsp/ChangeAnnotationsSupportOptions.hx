package nvim.type.lsp;

@:structInit class ChangeAnnotationsSupportOptions {
	/**
		
		Whether the client groups edits with equal labels into tree nodes,
		for instance all edits labelled with "Changes in Strings" would
		be a tree node.
	**/
	@:optional
	extern public var groupsOnLabel : Null<Bool>;

}