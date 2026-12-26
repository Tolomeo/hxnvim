package nvim.type.lsp;

extern typedef LSPAny = haxe.extern.EitherType<Bool, haxe.extern.EitherType<String, haxe.extern.EitherType<nvim.type.Decimal, haxe.extern.EitherType<nvim.type.lsp.LSPArray, haxe.extern.EitherType<nvim.type.lsp.LSPObject, haxe.extern.EitherType<nvim.type.lsp.Null, nvim.type.Uinteger>>>>>>;