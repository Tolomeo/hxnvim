package hxnvim.transpiler.generator;

import haxe.macro.Expr;
import haxe.Exception;

using hxnvim.common.NullTools;

import hxnvim.transpiler.symbol.Symbol;
import hxnvim.transpiler.generator.Type;
import hxnvim.transpiler.generator.Meta;

class AliasGenerator {
	public function new() {}

	function generateMeta(tableMeta:Array<SymbolMeta>) {
		return tableMeta.map(m -> switch (m) {
			case SymbolMeta.Deprecated:
				new MetaGenerator("deprecated").generate();
			case _:
				throw new Exception('Invalid meta for table: ${m}');
		});
	}

	public function generate(alias:Alias, ?aliasMeta:Array<SymbolMeta>):TypeDefinition {
		final name = alias.name;
		final params = alias.params.map(param -> ({
			name: param.name,
			constraints: param.constraints.map(constraint -> new LiteralTypeGenerator(constraint).generate()),
			defaultType: new LiteralTypeGenerator(param.defaultType).generate()
		} : TypeParamDecl));
		final kind = TDAlias(new LiteralTypeGenerator(alias.type).generate());
		final meta = this.generateMeta(aliasMeta.or([]));

		return {
			name: name,
			pack: [],
			params: params,
			kind: kind,
			meta: meta,
			fields: [],
			pos: null,
			isExtern: true
		}
	}
}
