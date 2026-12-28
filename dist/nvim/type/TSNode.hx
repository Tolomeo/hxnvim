package nvim.type;

@:structInit class TSNode {
	@:native("__has_ancestor")
	private extern function ____has_ancestor(node_types:lua.Table<Int, String>):Bool;

	/**
		 Check if the node has any of the given node types as its ancestor.
	**/
	inline public function __has_ancestor(node_types:Array<String>):Bool {
		final node_types:nvim.helper.Native.LuaArray<String> = node_types;
		return ____has_ancestor(node_types);
	}

	/**
		 Return the number of bytes spanned by this node.
	**/
	extern public function byte_length():Int;

	/**
		 Get the node's child at the given {index}, where zero represents the first
		 child.
	**/
	extern public function child(index:Int):Null<nvim.type.TSNode>;

	/**
		 Get the node's number of children.
	**/
	extern public function child_count():Int;

	@:native("child_with_descendant")
	private extern function __child_with_descendant(descendant:nvim.type.TSNode):Null<nvim.type.TSNode>;

	/**
		 Get the node's child that contains {descendant} (includes {descendant}).
		
		 For example, with the following node hierarchy:
		
		 ```
		 a -> b -> c
		
		 a:child_with_descendant(c) == b
		 a:child_with_descendant(b) == b
		 a:child_with_descendant(a) == nil
		 ```
	**/
	inline public function child_with_descendant(descendant:nvim.type.TSNode):Null<nvim.type.TSNode> {
		final descendant:nvim.helper.Native.LuaObject<nvim.type.TSNode> = descendant;
		return __child_with_descendant(descendant);
	}

	/**
		 Get the smallest node within this node that spans the given range of (row,
		 column) positions
	**/
	extern public function descendant_for_range(start_row:Int, start_col:Int, end_row:Int, end_col:Int):Null<nvim.type.TSNode>;

	@:native("end_")
	private extern function __end_():nvim.helper.Multireturn<Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the node's end position. Return three values: the row, column and
		 total byte count (all zero-based).
	**/
	inline public function end_():nvim.helper.Multireturn.Return3<Int, Int, Int> {
		return __end_();
	}

	@:native("equal")
	private extern function __equal(node:nvim.type.TSNode):Bool;

	/**
		 Check if {node} refers to the same node within the same tree.
	**/
	inline public function equal(node:nvim.type.TSNode):Bool {
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		return __equal(node);
	}

	/**
		 Check if the node is extra. Extra nodes represent things like comments,
		 which are not required by the grammar but can appear anywhere.
	**/
	extern public function extra():Bool;

	/**
		 Returns a list of all the node's children that have the given field name.
	**/
	extern public function field(name:String):lua.Table<Int, nvim.type.TSNode>;

	/**
		 Check if a syntax node has been edited.
	**/
	extern public function has_changes():Bool;

	/**
		 Check if the node is a syntax error or contains any syntax errors.
	**/
	extern public function has_error():Bool;

	/**
		 Get a unique identifier for the node inside its own tree.
		
		 No guarantees are made about this identifier's internal representation,
		 except for being a primitive Lua type with value equality (so not a
		 table). Presently it is a (non-printable) string.
		
		 Note: The `id` is not guaranteed to be unique for nodes from different
		 trees.
	**/
	extern public function id():String;

	/**
		 Iterates over all the direct children of {TSNode}, regardless of whether
		 they are named or not.
		 Returns the child node plus the eventual field name corresponding to this
		 child node.
	**/
	extern public function iter_children():() -> nvim.helper.Multireturn<nvim.type.TSNode, String, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Check if the node is missing. Missing nodes are inserted by the parser in
		 order to recover from certain kinds of syntax errors.
	**/
	extern public function missing():Bool;

	/**
		 Check if the node is named. Named nodes correspond to named rules in the
		 grammar, whereas anonymous nodes correspond to string literals in the
		 grammar.
	**/
	extern public function named():Bool;

	/**
		 Get the node's named child at the given {index}, where zero represents the
		 first named child.
	**/
	extern public function named_child(index:Int):Null<nvim.type.TSNode>;

	/**
		 Get the node's number of named children.
	**/
	extern public function named_child_count():Int;

	/**
		 Returns a list of the node's named children.
	**/
	extern public function named_children():lua.Table<Int, nvim.type.TSNode>;

	/**
		 Get the smallest named node within this node that spans the given range of
		 (row, column) positions
	**/
	extern public function named_descendant_for_range(start_row:Int, start_col:Int, end_row:Int, end_col:Int):Null<nvim.type.TSNode>;

	/**
		 Get the node's next named sibling.
	**/
	extern public function next_named_sibling():Null<nvim.type.TSNode>;

	/**
		 Get the node's next sibling.
	**/
	extern public function next_sibling():Null<nvim.type.TSNode>;

	/**
		 Get the node's immediate parent.
		 Prefer |TSNode:child_with_descendant()|
		 for iterating over the node's ancestors.
	**/
	extern public function parent():Null<nvim.type.TSNode>;

	/**
		 Get the node's previous named sibling.
	**/
	extern public function prev_named_sibling():Null<nvim.type.TSNode>;

	/**
		 Get the node's previous sibling.
	**/
	extern public function prev_sibling():Null<nvim.type.TSNode>;

	@:native("range")
	@:overload(function (self:nvim.type.TSNode, include_bytes:Bool) : nvim.helper.Multireturn<Int, Int, Int, Int, Int, Int> {})
	private extern function __range(?include_bytes:Bool):nvim.helper.Multireturn<Int, Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the range of the node.
		
		 Return four or six values:
		
		 - start row
		 - start column
		 - start byte (if {include_bytes} is `true`)
		 - end row
		 - end column
		 - end byte (if {include_bytes} is `true`)
		
		---
		
		```lua
		include_bytes:
		    | false
		```
	**/
	inline public function range(?include_bytes:Bool):nvim.helper.Multireturn.Return4<Int, Int, Int, Int> {
		return __range(include_bytes);
	}

	/**
		 Get an S-expression representing the node as a string.
	**/
	extern public function sexpr():String;

	@:native("start")
	private extern function __start():nvim.helper.Multireturn<Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the node's start position. Return three values: the row, column and
		 total byte count (all zero-based).
	**/
	inline public function start():nvim.helper.Multireturn.Return3<Int, Int, Int> {
		return __start();
	}

	/**
		 Get the node's type as a numerical id.
	**/
	extern public function symbol():Int;

	/**
		 Get the |TSTree| of the node.
	**/
	extern public function tree():nvim.type.TSTree;

	/**
		 Get the node's type as a string.
	**/
	extern public function type():String;

}