package nvim.type.lsp;

extern typedef InlineValue = haxe.extern.EitherType<nvim.type.lsp.InlineValueEvaluatableExpression, haxe.extern.EitherType<nvim.type.lsp.InlineValueText, nvim.type.lsp.InlineValueVariableLookup>>;