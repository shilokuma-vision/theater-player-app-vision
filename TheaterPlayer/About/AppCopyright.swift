//
//  AppCopyright.swift
//  TheaterPlayer
//
//  アプリ自身の著作権表示（ライセンスの画面の先頭に出す）。リポジトリの LICENSE と同じく All rights reserved で、
//  年と名義は App Store の著作権（AppStore/metadata/shared.json の copyright）と揃える（テストが確かめる）。
//

enum AppCopyright {
    /// 著作権表示。法的な表示なので、言語によらず英語のまま出す
    static let notice = "© 2026 Takumi Muraishi. All rights reserved."
}
