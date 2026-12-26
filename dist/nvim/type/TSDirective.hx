package nvim.type;

extern typedef TSDirective = (match:lua.Table<Int, lua.Table<Int, nvim.type.TSNode>>, _:Any, _:Any, predicate:lua.Table<Int, haxe.extern.EitherType<String, Int>>, metadata:nvim.type.vim.treesitter.query.TSMetadata) -> Dynamic;