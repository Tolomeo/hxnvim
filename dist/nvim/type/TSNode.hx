package nvim.type;

@:structInit class TSNode {
	@:native("__has_ancestor")
	private extern function ____has_ancestor(self:nvim.type.TSNode, node_types:lua.Table<Int, String>):Bool;

	/**
		 Check if the node has any of the given node types as its ancestor.
	**/
	inline public function __has_ancestor(self:nvim.type.TSNode, node_types:Array<String>):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		final node_types:nvim.helper.Native.LuaArray<String> = node_types;
		return ____has_ancestor(self, node_types);
	}

	@:native("byte_length")
	private extern function __byte_length(self:nvim.type.TSNode):Int;

	/**
		 Return the number of bytes spanned by this node.
	**/
	inline public function byte_length(self:nvim.type.TSNode):Int {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __byte_length(self);
	}

	@:native("child")
	private extern function __child(self:nvim.type.TSNode, index:Int):Null<nvim.type.TSNode>;

	/**
		 Get the node's child at the given {index}, where zero represents the first
		 child.
	**/
	inline public function child(self:nvim.type.TSNode, index:Int):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __child(self, index);
	}

	@:native("child_count")
	private extern function __child_count(self:nvim.type.TSNode):Int;

	/**
		 Get the node's number of children.
	**/
	inline public function child_count(self:nvim.type.TSNode):Int {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __child_count(self);
	}

	@:native("child_with_descendant")
	private extern function __child_with_descendant(self:nvim.type.TSNode, descendant:nvim.type.TSNode):Null<nvim.type.TSNode>;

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
	inline public function child_with_descendant(self:nvim.type.TSNode, descendant:nvim.type.TSNode):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		final descendant:nvim.helper.Native.LuaObject<nvim.type.TSNode> = descendant;
		return __child_with_descendant(self, descendant);
	}

	@:native("descendant_for_range")
	private extern function __descendant_for_range(self:nvim.type.TSNode, start_row:Int, start_col:Int, end_row:Int, end_col:Int):Null<nvim.type.TSNode>;

	/**
		 Get the smallest node within this node that spans the given range of (row,
		 column) positions
	**/
	inline public function descendant_for_range(self:nvim.type.TSNode, start_row:Int, start_col:Int, end_row:Int, end_col:Int):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __descendant_for_range(self, start_row, start_col, end_row, end_col);
	}

	@:native("end_")
	private extern function __end_(self:nvim.type.TSNode):nvim.helper.Multireturn<Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the node's end position. Return three values: the row, column and
		 total byte count (all zero-based).
	**/
	inline public function end_(self:nvim.type.TSNode):nvim.helper.Multireturn.Return3<Int, Int, Int> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __end_(self);
	}

	@:native("equal")
	private extern function __equal(self:nvim.type.TSNode, node:nvim.type.TSNode):Bool;

	/**
		 Check if {node} refers to the same node within the same tree.
	**/
	inline public function equal(self:nvim.type.TSNode, node:nvim.type.TSNode):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		final node:nvim.helper.Native.LuaObject<nvim.type.TSNode> = node;
		return __equal(self, node);
	}

	@:native("extra")
	private extern function __extra(self:nvim.type.TSNode):Bool;

	/**
		 Check if the node is extra. Extra nodes represent things like comments,
		 which are not required by the grammar but can appear anywhere.
	**/
	inline public function extra(self:nvim.type.TSNode):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __extra(self);
	}

	@:native("field")
	private extern function __field(self:nvim.type.TSNode, name:String):lua.Table<Int, nvim.type.TSNode>;

	/**
		 Returns a list of all the node's children that have the given field name.
	**/
	inline public function field(self:nvim.type.TSNode, name:String):lua.Table<Int, nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __field(self, name);
	}

	@:native("has_changes")
	private extern function __has_changes(self:nvim.type.TSNode):Bool;

	/**
		 Check if a syntax node has been edited.
	**/
	inline public function has_changes(self:nvim.type.TSNode):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __has_changes(self);
	}

	@:native("has_error")
	private extern function __has_error(self:nvim.type.TSNode):Bool;

	/**
		 Check if the node is a syntax error or contains any syntax errors.
	**/
	inline public function has_error(self:nvim.type.TSNode):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __has_error(self);
	}

	@:native("id")
	private extern function __id(self:nvim.type.TSNode):String;

	/**
		 Get a unique identifier for the node inside its own tree.
		
		 No guarantees are made about this identifier's internal representation,
		 except for being a primitive Lua type with value equality (so not a
		 table). Presently it is a (non-printable) string.
		
		 Note: The `id` is not guaranteed to be unique for nodes from different
		 trees.
	**/
	inline public function id(self:nvim.type.TSNode):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __id(self);
	}

	@:native("iter_children")
	private extern function __iter_children(self:nvim.type.TSNode):() -> nvim.helper.Multireturn<nvim.type.TSNode, String, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Iterates over all the direct children of {TSNode}, regardless of whether
		 they are named or not.
		 Returns the child node plus the eventual field name corresponding to this
		 child node.
	**/
	inline public function iter_children(self:nvim.type.TSNode):() -> nvim.helper.Multireturn<nvim.type.TSNode, String, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __iter_children(self);
	}

	@:native("missing")
	private extern function __missing(self:nvim.type.TSNode):Bool;

	/**
		 Check if the node is missing. Missing nodes are inserted by the parser in
		 order to recover from certain kinds of syntax errors.
	**/
	inline public function missing(self:nvim.type.TSNode):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __missing(self);
	}

	@:native("named")
	private extern function __named(self:nvim.type.TSNode):Bool;

	/**
		 Check if the node is named. Named nodes correspond to named rules in the
		 grammar, whereas anonymous nodes correspond to string literals in the
		 grammar.
	**/
	inline public function named(self:nvim.type.TSNode):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __named(self);
	}

	@:native("named_child")
	private extern function __named_child(self:nvim.type.TSNode, index:Int):Null<nvim.type.TSNode>;

	/**
		 Get the node's named child at the given {index}, where zero represents the
		 first named child.
	**/
	inline public function named_child(self:nvim.type.TSNode, index:Int):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __named_child(self, index);
	}

	@:native("named_child_count")
	private extern function __named_child_count(self:nvim.type.TSNode):Int;

	/**
		 Get the node's number of named children.
	**/
	inline public function named_child_count(self:nvim.type.TSNode):Int {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __named_child_count(self);
	}

	@:native("named_children")
	private extern function __named_children(self:nvim.type.TSNode):lua.Table<Int, nvim.type.TSNode>;

	/**
		 Returns a list of the node's named children.
	**/
	inline public function named_children(self:nvim.type.TSNode):lua.Table<Int, nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __named_children(self);
	}

	@:native("named_descendant_for_range")
	private extern function __named_descendant_for_range(self:nvim.type.TSNode, start_row:Int, start_col:Int, end_row:Int, end_col:Int):Null<nvim.type.TSNode>;

	/**
		 Get the smallest named node within this node that spans the given range of
		 (row, column) positions
	**/
	inline public function named_descendant_for_range(self:nvim.type.TSNode, start_row:Int, start_col:Int, end_row:Int, end_col:Int):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __named_descendant_for_range(self, start_row, start_col, end_row, end_col);
	}

	@:native("next_named_sibling")
	private extern function __next_named_sibling(self:nvim.type.TSNode):Null<nvim.type.TSNode>;

	/**
		 Get the node's next named sibling.
	**/
	inline public function next_named_sibling(self:nvim.type.TSNode):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __next_named_sibling(self);
	}

	@:native("next_sibling")
	private extern function __next_sibling(self:nvim.type.TSNode):Null<nvim.type.TSNode>;

	/**
		 Get the node's next sibling.
	**/
	inline public function next_sibling(self:nvim.type.TSNode):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __next_sibling(self);
	}

	@:native("parent")
	private extern function __parent(self:nvim.type.TSNode):Null<nvim.type.TSNode>;

	/**
		 Get the node's immediate parent.
		 Prefer |TSNode:child_with_descendant()|
		 for iterating over the node's ancestors.
	**/
	inline public function parent(self:nvim.type.TSNode):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __parent(self);
	}

	@:native("prev_named_sibling")
	private extern function __prev_named_sibling(self:nvim.type.TSNode):Null<nvim.type.TSNode>;

	/**
		 Get the node's previous named sibling.
	**/
	inline public function prev_named_sibling(self:nvim.type.TSNode):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __prev_named_sibling(self);
	}

	@:native("prev_sibling")
	private extern function __prev_sibling(self:nvim.type.TSNode):Null<nvim.type.TSNode>;

	/**
		 Get the node's previous sibling.
	**/
	inline public function prev_sibling(self:nvim.type.TSNode):Null<nvim.type.TSNode> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __prev_sibling(self);
	}

	@:native("range")
	@:overload(function (self:nvim.type.TSNode, include_bytes:Bool) : nvim.helper.Multireturn<Int, Int, Int, Int, Int, Int> {})
	private extern function __range(self:nvim.type.TSNode, ?include_bytes:Bool):nvim.helper.Multireturn<Int, Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function range(self:nvim.type.TSNode, ?include_bytes:Bool):nvim.helper.Multireturn.Return4<Int, Int, Int, Int> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __range(self, include_bytes);
	}

	@:native("sexpr")
	private extern function __sexpr(self:nvim.type.TSNode):String;

	/**
		 Get an S-expression representing the node as a string.
	**/
	inline public function sexpr(self:nvim.type.TSNode):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __sexpr(self);
	}

	@:native("start")
	private extern function __start(self:nvim.type.TSNode):nvim.helper.Multireturn<Int, Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the node's start position. Return three values: the row, column and
		 total byte count (all zero-based).
	**/
	inline public function start(self:nvim.type.TSNode):nvim.helper.Multireturn.Return3<Int, Int, Int> {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __start(self);
	}

	@:native("symbol")
	private extern function __symbol(self:nvim.type.TSNode):Int;

	/**
		 Get the node's type as a numerical id.
	**/
	inline public function symbol(self:nvim.type.TSNode):Int {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __symbol(self);
	}

	@:native("tree")
	private extern function __tree(self:nvim.type.TSNode):nvim.type.TSTree;

	/**
		 Get the |TSTree| of the node.
	**/
	inline public function tree(self:nvim.type.TSNode):nvim.type.TSTree {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __tree(self);
	}

	@:native("type")
	private extern function __type(self:nvim.type.TSNode):String;

	/**
		 Get the node's type as a string.
	**/
	inline public function type(self:nvim.type.TSNode):String {
		final self:nvim.helper.Native.LuaObject<nvim.type.TSNode> = self;
		return __type(self);
	}

}