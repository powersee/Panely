import Testing
import Foundation
@testable import Panely

/// "System Default" follows the Mac's *primary* language when Panely ships
/// it, and falls back to English otherwise.
struct AppLocalizationTests {

    @Test(arguments: [
        (["ko-KR", "en"], "ko"),
        (["ko"], "ko"),
        (["zh-Hans-CN", "en"], "zh-Hans"),
        (["zh-CN"], "zh-Hans"),
        (["zh-SG"], "zh-Hans"),
        (["zh"], "zh-Hans"),
        (["en-GB"], "en"),
        (["en-US", "ko-KR"], "en"),
        (["ja-JP", "ko-KR"], "en"),
        (["zh-Hant-TW"], "en"),
        (["zh-TW"], "en"),
        (["zh-HK"], "en"),
        ([], "en"),
    ])
    func systemDefaultResolution(systemLanguages: [String], expected: String) {
        #expect(AppLocalization.resolve(.system, systemLanguages: systemLanguages) == expected)
    }

    @Test func explicitChoiceIgnoresTheSystemLanguage() {
        #expect(AppLocalization.resolve(.english, systemLanguages: ["ko-KR"]) == "en")
        #expect(AppLocalization.resolve(.korean, systemLanguages: ["ja-JP"]) == "ko")
        #expect(AppLocalization.resolve(.chinese, systemLanguages: ["ja-JP"]) == "zh-Hans")
        #expect(AppLocalization.appleLanguagesOverride(for: .chinese, systemLanguages: ["en-US"]) == ["zh-Hans"])
    }

    @Test func applySwitchesTheLookupBundle() {
        let localization = AppLocalization(language: "en")
        #expect(String(localized: "Language", bundle: localization.bundle) == "Language")

        localization.apply(.korean)
        #expect(String(localized: "Language", bundle: localization.bundle) == "언어")

        localization.apply(.chinese)
        #expect(localization.language == "zh-Hans")
        #expect(String(localized: "Language", bundle: localization.bundle) == "语言")

        localization.apply(.system, systemLanguages: ["ja-JP"])
        #expect(localization.language == "en")
        #expect(String(localized: "Language", bundle: localization.bundle) == "Language")
    }

    @Test func englishLookupWorksEvenWhenTheProcessIsKorean() {
        // The English table must exist on its own (en.lproj); otherwise a
        // Korean launch switched to English would keep Korean text.
        #expect(Bundle.main.path(forResource: "en", ofType: "lproj") != nil)
    }

    @Test func simplifiedChineseLocalizationShipsAsItsOwnBundle() throws {
        let url = try #require(Bundle.main.url(forResource: "zh-Hans", withExtension: "lproj"))
        let chinese = try #require(Bundle(url: url))
        #expect(Bundle.main.localizations.contains("zh-Hans"))
        #expect(String(localized: "Language", bundle: chinese) == "语言")
        #expect(String(localized: "Bookmarks", bundle: chinese) == "书签")
    }

    @Test func languageChangesAreObservable() {
        let localization = AppLocalization(language: "en")
        var changed = false
        withObservationTracking {
            _ = localization.bundle
        } onChange: {
            changed = true
        }

        localization.apply(.korean)

        #expect(changed)
    }
}
