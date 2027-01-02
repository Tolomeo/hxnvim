package hxnvim;

import haxe.Exception;
import haxe.DynamicAccess;
import Reflect;

typedef Override = String;

class Config {
	public static var logLevel:Int = 5;
	public static var outputDir:String = "";
	public static var outputPack:String = "";
	public static var overrides:DynamicAccess<Override> = {
		// The class vim.Ringbuf is annotated as having a generic which then is never used
		"vim.Ringbuf": "{
			generics: []
		}",
		// The nvim_eval_statusline returns a type which is incorrectly read by luals, taking it from the method documentation
		// which contains a help tag |Dict| and as such is read as a type in a type union
		"vim.api": "
			var nvim_eval_statusline_return = Lambda.find(
				value.infer.type.fields,
				function(field) { return field.name == 'nvim_eval_statusline'; }
			).infer.type.returns[0];

			nvim_eval_statusline_return.infer.type = nvim_eval_statusline_return.infer.type.types[1];

			value;
		"
	};

	public static function set(values:Dynamic<Dynamic>) {
		for (field in Reflect.fields(values)) {
			final value = Reflect.field(values, field);

			switch (Reflect.field(Config, field)) {
				case null:
					throw new Exception('Error setting config value named "${field}": not found');
				case current:
					switch [
						Type.enumConstructor(Type.typeof(current)),
						Type.enumConstructor(Type.typeof(value))
					] {
						case [currentType, valueType] if (currentType != valueType):
							throw new Exception('Error setting config value named "${field}": type mismatch, wants "${currentType}", received "${valueType}"');
						case _:
							Reflect.setField(Config, field, value);
					}
			}
		}
	}
}
