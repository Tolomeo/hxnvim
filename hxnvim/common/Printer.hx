package hxnvim.common;

import haxe.macro.Expr.Field;
import haxe.macro.Expr.TypeParamDecl;

class Printer extends haxe.macro.Printer {
	// Printing constraints without parenthesis
	override public function printTypeParamDecl(tpd:TypeParamDecl)
		return (tpd.meta != null && tpd.meta.length > 0 ? tpd.meta.map(printMetadata).join(" ") + " " : "")
			+ tpd.name
			+ (tpd.params != null && tpd.params.length > 0 ? "<" + tpd.params.map(printTypeParamDecl).join(", ") + ">" : "")
			+ (tpd.constraints != null && tpd.constraints.length > 0 ? ":" + tpd.constraints.map(printComplexType).join(",") : "")
			+ (tpd.defaultType != null ? "=" + printComplexType(tpd.defaultType) : "");

	// Adding an empty line after each field
	override public function printFieldWithDelimiter(f:Field):String {
		return '${super.printFieldWithDelimiter(f)}\n';
	}
}
