package nvim.type.lsp;

extern typedef Handler = (?err:nvim.type.lsp.ResponseError, result:Any, context:nvim.type.lsp.HandlerContext, ?config:lua.Table.AnyTable) -> Dynamic;