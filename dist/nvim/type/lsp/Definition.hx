package nvim.type.lsp;

extern typedef Definition = haxe.extern.EitherType<nvim.type.lsp.Location, lua.Table<Int, nvim.type.lsp.Location>>;