@freestanding(expression)
public macro L(_ key: String, _ defaultValue: String? = nil) -> String =
	#externalMacro(module: "LMacroPlugin", type: "LocalizedMacro")
