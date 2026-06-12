//
//  Plugin.swift
//  LMacro
//
//  Created by Nick Bedford on 12/6/2026.
//

import SwiftSyntaxMacros
import SwiftCompilerPlugin

@main
struct LMacroPlugin: CompilerPlugin
{
	let providingMacros: [any SwiftSyntaxMacros.Macro.Type] = [LocalizedMacro.self]
}
