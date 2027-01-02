package hxnvim.transpiler.generator;

import haxe.macro.Expr;
import haxe.Exception;

using hxnvim.common.NullTools;

import hxnvim.transpiler.symbol.Symbol;
import hxnvim.transpiler.generator.Type;
import hxnvim.transpiler.generator.Meta;

class AliasGenerator {
	public function new() {}

	function generateMeta(aliasMeta:Array<SymbolMeta>) {
		return aliasMeta.map(m -> switch (m) {
			case SymbolMeta.Deprecated:
				new MetaGenerator("deprecated").generate();
			case _:
				throw new Exception('Invalid meta for table: ${m}');
		});
	}

	function generateParams(aliasParams:Array<Param>) {
		return aliasParams.map(param -> ({
			name: param.name,
			constraints: param.constraints.map(constraint -> new LiteralTypeGenerator(constraint).generate()),
			/* #if (haxe_ver >= "4.3.0")
			defaultType: new LiteralTypeGenerator(param.defaultType).generate()
			#end */
		} : TypeParamDecl));
	}

	public function generate(alias:Alias, ?aliasMeta:Array<SymbolMeta>):TypeDefinition {
		final name = alias.name;
		final params = this.generateParams(alias.params);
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
