//
//  LicenseTests.swift
//  TheaterPlayerTests
//
//  ライセンスの画面（アプリの著作権表示と、LGPL・BSD が求める表示）に出す物が、アプリに入っているか。
//

import Foundation
import Testing
@testable import TheaterPlayer

struct LicenseTests {
    /// どのソフトウェアも、ライセンスの全文をアプリから読める
    @Test func everyComponentHasItsLicenseText() throws {
        for component in OpenSourceLicenses.components {
            let text = try #require(component.licenseText, "\(component.name) のライセンスの全文が無い")
            #expect(!text.isEmpty)
        }
    }

    /// FFmpeg は LGPL 2.1 の全文、dav1d は BSD の著作権の表示を付ける
    @Test func licenseTextsMatchTheirLicenses() throws {
        let ffmpeg = try #require(OpenSourceLicenses.components.first { $0.name == "FFmpeg" }?.licenseText)
        #expect(ffmpeg.contains("GNU LESSER GENERAL PUBLIC LICENSE"))
        #expect(ffmpeg.contains("Version 2.1"))
        let dav1d = try #require(OpenSourceLicenses.components.first { $0.name == "dav1d" }?.licenseText)
        #expect(dav1d.contains("VideoLAN and dav1d authors"))
    }

    /// アプリ自身は All rights reserved で、年と名義は App Store の著作権（AppStore/metadata/shared.json）と同じ
    @Test func appCopyrightMatchesAppStore() throws {
        let root = URL(filePath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
        let data = try Data(contentsOf: root.appending(path: "AppStore/metadata/shared.json"))
        let shared = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let copyright = try #require(shared["copyright"] as? String)
        #expect(AppCopyright.notice == "\(copyright). All rights reserved.")
    }

    /// アプリ自身の MIT License は、ライセンスの画面にもアプリの中にも出さない（オープンソースのソフトウェアの一覧は第三者の物だけ）
    @Test func appItselfIsNotListedAsOpenSource() {
        #expect(!OpenSourceLicenses.components.contains { $0.name == "Theater Player" })
        #expect(!OpenSourceLicenses.components.contains { $0.license.contains("MIT") })
        #expect(Bundle.main.url(forResource: "TheaterPlayer-MIT", withExtension: "txt") == nil)
    }

    /// この版のソースの入手先は、アプリの版の Release
    @Test func releaseLinkUsesTheAppVersion() {
        #expect(!OpenSourceLicenses.appVersion.isEmpty)
        #expect(OpenSourceLicenses.release.absoluteString.hasSuffix("/releases/tag/v\(OpenSourceLicenses.appVersion)"))
    }
}
