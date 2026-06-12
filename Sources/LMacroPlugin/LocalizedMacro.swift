//
//  LocalizedMacro.swift
//  LMacro
//
//  Created by Nick Bedford on 12/6/2026.
//

import SwiftSyntax
import SwiftSyntaxMacros

public struct LocalizedMacro: ExpressionMacro
{
	public static func expansion(
		of node: some FreestandingMacroExpansionSyntax,
		in context: some MacroExpansionContext) throws -> ExprSyntax
	{
		let args = node.arguments
		
		guard let keyExpr = args.first?.expression else
		{
			throw MacroError.missingKey
		}
		
		if args.count > 1, let defaultExpr = args.last?.expression
		{
			return "String(localized: \(keyExpr), defaultValue: String.LocalizationValue(\(defaultExpr)))"
		}
		else
		{
			return "String(localized: \(keyExpr))"
		}
	}
}

enum MacroError: Error, CustomStringConvertible
{
	case missingKey
	var description: String { "#L requires a key argument" }
}
