//
//  Copyright © 2026 Jesús Alfredo Hernández Alarcón. All rights reserved.
//

@testable import DynamicList
import Foundation
import Testing

@Suite("Localization Tests")
struct LocalizationTests {
	@Test("Language has a text for every key", arguments: ["en", "es-MX", "de", "fr", "it", "ja", "pt", "zh-Hans"])
	func strings_haveATextForEveryKey(language: String) throws {
		let english = try strings(for: "en")
		let translated = try strings(for: language)

		#expect(Set(translated.keys) == Set(english.keys))
		#expect(translated.filter(\.value.isEmpty).isEmpty)
	}

	private func strings(for language: String) throws -> [String: String] {
		let directory = try #require(Bundle.module.url(forResource: language, withExtension: "lproj"), "Missing language \(language)")
		let data = try Data(contentsOf: directory.appendingPathComponent("Localizable.strings"))
		return try #require(PropertyListSerialization.propertyList(from: data, format: nil) as? [String: String])
	}
}
