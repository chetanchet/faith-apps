import XCTest
@testable import FaithCore

final class LocalizationTests: XCTestCase {
    func testBrandLanguageCounts() {
        XCTAssertEqual(FaithBrandConfig.selah.supportedLanguages.map(\.code), [
            "en", "es", "pt-BR", "fr", "ko", "de", "it", "pl", "fil", "ru", "uk", "nl", "ro", "sw", "zh-Hans"
        ])
        XCTAssertEqual(FaithBrandConfig.noorLock.supportedLanguages.map(\.code), [
            "en", "ar", "id", "tr", "ur", "ms", "bn", "fa", "fr", "de"
        ])
        XCTAssertEqual(FaithBrandConfig.sankalp.supportedLanguages.map(\.code), [
            "en", "hi", "te", "ta", "gu"
        ])
    }

    func testRTLFlags() {
        XCTAssertTrue(FaithLanguage.arabic.isRTL)
        XCTAssertTrue(FaithLanguage.urdu.isRTL)
        XCTAssertTrue(FaithLanguage.persian.isRTL)
        XCTAssertFalse(FaithLanguage.english.isRTL)
        XCTAssertFalse(FaithLanguage.hindi.isRTL)
        XCTAssertEqual(FaithLanguage.rtlCodes, ["ar", "ur", "fa"])
    }

    func testUICatalogCompleteness() {
        for language in FaithLanguage.allKnown {
            let strings = FaithL10n.ui(language)
            XCTAssertFalse(strings.allValues.contains(where: { $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }), language.code)
            if language.code != "en" {
                XCTAssertNotEqual(strings.today, FaithL10n.ui("en").today, language.code)
                XCTAssertNotEqual(strings.language, FaithL10n.ui("en").language, language.code)
                XCTAssertNotEqual(strings.holdToUnlock, FaithL10n.ui("en").holdToUnlock, language.code)
                XCTAssertFalse(strings.lockScreenPreview.isEmpty, language.code)
            }
        }
    }

    func testCopyCatalogCompleteness() {
        let brands: [(FaithBrandConfig, [FaithLanguage])] = [
            (.selah, FaithBrandConfig.selah.supportedLanguages),
            (.noorLock, FaithBrandConfig.noorLock.supportedLanguages),
            (.sankalp, FaithBrandConfig.sankalp.supportedLanguages)
        ]
        for (brand, languages) in brands {
            for language in languages {
                let copy = FaithL10n.copy(for: brand, language: language)
                XCTAssertFalse(copy.allValues.contains(where: { $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }), "\(brand.appName) \(language.code)")
                if language.code != "en" {
                    XCTAssertNotEqual(copy.welcomeSubtitle, brand.copy.welcomeSubtitle, "\(brand.appName) \(language.code)")
                }
            }
        }
    }

    func testLanguagePersistence() {
        let memory = InMemoryKeyValueStore()
        let store = AppGroupStore(suiteName: "group.test.faith.lang.\(UUID().uuidString)", defaults: memory)
        store.resetForTesting()
        XCTAssertEqual(store.language(for: .selah, device: Locale(identifier: "es-MX")).code, "es")
        store.setLanguage(.korean, for: .selah)
        XCTAssertEqual(store.language(for: .selah).code, "ko")
        store.setLanguage(.arabic, for: .noorLock)
        XCTAssertEqual(store.settings().preferredLanguageCode, "ar")
    }

    func testContentTranslationsExist() {
        let selah = SacredPassage(id: "psalm-46-10", title: "Psalm 46:10", translation: "Be still, and know that I am God.", reference: "Psalm 46:10", category: "verse")
        XCTAssertEqual(FaithL10n.localize(selah, language: .spanish).translation, "Estad quietos, y conoced que yo soy Dios.")
        let noor = SacredPassage(id: "1-1", title: "Al-Fatihah 1:1", translation: "In the name of Allah, the Beneficent, the Merciful.", reference: "Al-Fatihah 1:1", category: "ayah")
        XCTAssertTrue(FaithL10n.localize(noor, language: .arabic).translation.contains("الله"))
        let gita = SacredPassage(id: "gita-2-47", title: "Bhagavad Gita 2.47", translation: "You have a right to the work itself, never to its fruits.", reference: "Bhagavad Gita 2.47", category: "shloka")
        XCTAssertTrue(FaithL10n.localize(gita, language: .hindi).translation.contains("कर्म"))
    }
}
