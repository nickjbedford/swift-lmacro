// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "LMacro",
	platforms: [.iOS(.v17), .macOS(.v14)],
	products: [
		.library(name: "LMacro", targets: ["LMacro"]),
	],
	dependencies: [
		.package(url: "https://github.com/apple/swift-syntax.git", from: "602.0.0"),
	],
    targets: [
		.macro(
			name: "LMacroPlugin",
			dependencies: [
				.product(name: "SwiftSyntax", package: "swift-syntax"),
				.product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
				.product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
			]
		),
		.target(name: "LMacro", dependencies: ["LMacroPlugin"]),
    ],
    swiftLanguageModes: [.v6]
)
