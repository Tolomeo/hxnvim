package nvim.type.lsp;

extern typedef PrepareRenameResult = haxe.extern.EitherType<nvim.type.lsp.PrepareRenameDefaultBehavior, haxe.extern.EitherType<nvim.type.lsp.PrepareRenamePlaceholder, nvim.type.lsp.Range>>;