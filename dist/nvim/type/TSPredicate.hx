package nvim.type;

extern typedef TSPredicate = (match:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, pattern:Int, source:haxe.extern.EitherType<String, Int>, predicate:lua.Table<Int, Any>) -> Bool;